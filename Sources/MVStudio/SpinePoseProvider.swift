import Foundation
import CryptoKit
import ImageIO
import SpineBridge

private final class SpineInstance {
    let handle: OpaquePointer
    let playback: SpinePlayback
    var nextStep = 0

    init(asset: OpaquePointer, playback: SpinePlayback) throws {
        guard let instance = mv_spine_instance_create(asset) else { throw StudioError.message("Spineの再生状態を作成できません。") }
        handle = instance
        self.playback = playback
    }
    deinit { mv_spine_instance_destroy(handle) }
}

/// Handles and their borrowed arrays stay on SpinePoseProvider's serial executor.
private final class SpineSession {
    let handle: OpaquePointer
    let descriptor: SpineAssetDescriptor
    let pages: SpinePages
    private let baseCost: Int
    var cost: Int { baseCost + instances.count * descriptor.features.instanceCost }
    deinit { instances.removeAll(); shared = nil; mv_spine_destroy(handle) }

    init(skeletonURL: URL, atlasURL: URL, cancellation: ExportCancellation? = nil) throws {
        let json = try Self.read(skeletonURL, limit: 32 * 1024 * 1024, cancellation: cancellation)
        let atlas = try Self.read(atlasURL, limit: 4 * 1024 * 1024, cancellation: cancellation)
        guard let jsonString = String(data: json, encoding: .utf8), let atlasString = String(data: atlas, encoding: .utf8),
              !jsonString.contains("\0"), !atlasString.contains("\0") else { throw StudioError.message("Spineの文字コードが不正です。") }
        let (version, features) = try SpineValidation.inspect(json)
        var error = [CChar](repeating: 0, count: 1024)
        guard let handle = mv_spine_create(jsonString, atlasString, &error, Int32(error.count)) else { throw StudioError.message(String(cString: error)) }
        self.handle = handle
        do {
            var digest = SHA256(); digest.update(data: json); digest.update(data: atlas)
            var loaded: [SpinePage] = []; var total = json.count + atlas.count
            let folder = atlasURL.deletingLastPathComponent().resolvingSymlinksInPath().standardizedFileURL
            let count = mv_spine_page_count(handle)
            guard count > 0, count <= 32 else { throw StudioError.message("Spine atlasのページ数が上限を超えています。") }
            for index in 0..<count {
                let name = String(cString: mv_spine_page_name(handle, index))
                let url = folder.appendingPathComponent(name).resolvingSymlinksInPath().standardizedFileURL
                guard !name.hasPrefix("/"), !name.contains("://"), url.path.hasPrefix(folder.path + "/"), url.pathExtension.lowercased() == "png" else { throw StudioError.message("atlasのPNGはatlasと同じフォルダ内に置いてください。") }
                let bytes = try Self.read(url, limit: 64 * 1024 * 1024, cancellation: cancellation)
                var info = [Int32](repeating: 0, count: 7); mv_spine_page_info(handle, index, &info)
                let page = try Self.decode(bytes, info: info, cancellation: cancellation)
                total += page.bytes.count
                guard total <= 256 * 1024 * 1024 else { throw StudioError.message("Spine素材は展開後256MiB以内にしてください。") }
                digest.update(data: Data(name.utf8)); digest.update(data: bytes); loaded.append(page)
            }
            let animations = (0..<mv_spine_animation_count(handle)).map {
                SpineAnimation(name: String(cString: mv_spine_animation_name(handle, $0)), duration: mv_spine_animation_duration(handle, $0))
            }
            var b = [Float](repeating: 0, count: 4); mv_spine_bounds(handle, &b)
            descriptor = SpineAssetDescriptor(atlasReference: AssetReference(url: atlasURL, projectURL: URL(fileURLWithPath: "/")), exportVersion: version,
                referenceBounds: SpineBounds(x: Double(b[0]), y: Double(b[1]), width: Double(b[2]), height: Double(b[3])), animations: animations, features: features)
            guard descriptor.isValid else { throw StudioError.message("Spineの基準矩形・アニメーションが不正です。") }
            animationIndices = Dictionary(uniqueKeysWithValues: animations.enumerated().map { ($1.name, Int32($0)) })
            baseCost = total + 2 * features.instanceCost
            pages = SpinePages(revision: digest.finalize().map { String(format: "%02x", $0) }.joined(), pages: loaded)
        } catch { mv_spine_destroy(handle); throw error }
    }

    private var instances: [UUID: SpineInstance] = [:]
    private var shared: SpineInstance?
    private let animationIndices: [String: Int32]

    func retainActive(_ ids: Set<UUID>) {
        instances = instances.filter { ids.contains($0.key) }
    }

    func packet(playback: SpinePlayback, time: Double, bounds: CGRect, localTime: Double = 0,
                clipID: UUID? = nil, cancellation: ExportCancellation? = nil) throws -> SpineDrawPacket {
        guard playback.isValid, time.isFinite, time >= 0 else { throw StudioError.message("Spineの再生時刻が不正です。") }
        try descriptor.features.validate(end: time)
        guard playback.names.allSatisfy({ animationIndices[$0] != nil }) else {
            throw StudioError.message("Spineのアニメーション名を確認してください。")
        }
        let physics = descriptor.features.physicsCount > 0
        let instance: SpineInstance
        if !physics {
            if let shared { instance = shared }
            else {
                instance = try SpineInstance(asset: handle, playback: playback)
                shared = instance
            }
        } else if let clipID, let current = instances[clipID], current.playback == playback {
            instance = current
        } else {
            instance = try SpineInstance(asset: handle, playback: playback)
        }
        if let clipID { instances[clipID] = nil }
        try evaluate(instance, playback: playback, time: time, localTime: localTime, cancellation: cancellation)
        var n: Int32 = 0
        let vp = mv_spine_vertices(handle, &n); let vertices = Array(UnsafeBufferPointer(start: vp, count: Int(n)))
        let ip = mv_spine_indices(handle, &n); let indices = Array(UnsafeBufferPointer(start: ip, count: Int(n)))
        let cp = mv_spine_commands(handle, &n); let commands = Array(UnsafeBufferPointer(start: cp, count: Int(n)))
        let packet = SpineDrawPacket(vertices: vertices, indices: indices, commands: commands, pages: pages, referenceBounds: bounds)
        guard packet.bounds.width <= 16384, packet.bounds.height <= 16384,
              packet.bounds.width * packet.bounds.height * 8 <= 256 * 1024 * 1024 else { throw StudioError.message("Spineの描画領域が上限を超えています。") }
        if physics, let clipID { instances[clipID] = instance }
        return packet
    }

    private func evaluate(_ instance: SpineInstance, playback: SpinePlayback, time: Double,
                          localTime: Double, cancellation: ExportCancellation?) throws {
        func sample(_ t: Double, local: Double) -> MVSpineSample {
            let request = playback.resolved(at: local)
            return MVSpineSample(first: animationIndices[request.animation] ?? -1,
                                 second: request.secondAnimation.flatMap { animationIndices[$0] } ?? -1,
                                 weight: request.weight, time: t)
        }
        var error = [CChar](repeating: 0, count: 1024)
        func run(_ batch: [MVSpineSample], display: UnsafePointer<MVSpineSample>?) throws {
            try Task.checkCancellation()
            try cancellation?.check()
            guard mv_spine_evaluate(handle, instance.handle, batch, Int32(batch.count), display,
                                    playback.loop ? 1 : 0, &error, Int32(error.count)) == 1 else {
                throw StudioError.message(String(cString: error))
            }
        }
        if descriptor.features.physicsCount > 0 {
            let hz = Double(descriptor.features.hz)
            let target = Int((time * hz + 1e-9).rounded(.down))
            if instance.nextStep > target + 1 { instance.nextStep = 0 }
            var batch: [MVSpineSample] = []
            batch.reserveCapacity(32)
            while instance.nextStep <= target {
                batch.removeAll(keepingCapacity: true)
                for step in instance.nextStep...min(target, instance.nextStep + 31) {
                    let t = Double(step) / hz
                    batch.append(sample(t, local: t - playback.sourceIn))
                }
                try run(batch, display: nil)
                instance.nextStep += batch.count
            }
        }
        var display = sample(time, local: localTime)
        try run([], display: &display)
    }

    private static func read(_ url: URL, limit: Int, cancellation: ExportCancellation?) throws -> Data {
        try Task.checkCancellation(); try cancellation?.check()
        let size = (try url.resourceValues(forKeys: [.fileSizeKey])).fileSize ?? 0
        guard size > 0, size <= limit else { throw StudioError.message("Spineファイルのサイズが不正です: " + url.lastPathComponent) }
        let data = try Data(contentsOf: url)
        guard data.count <= limit else { throw StudioError.message("Spineファイルが大きすぎます。") }
        try Task.checkCancellation(); try cancellation?.check()
        return data
    }

    private static func decode(_ data: Data, info: [Int32], cancellation: ExportCancellation?) throws -> SpinePage {
        guard let source = CGImageSourceCreateWithData(data as CFData, nil),
              let props = CGImageSourceCopyPropertiesAtIndex(source, 0, nil) as? [CFString: Any],
              let width = props[kCGImagePropertyPixelWidth] as? Int, let height = props[kCGImagePropertyPixelHeight] as? Int,
              width > 0, height > 0, width <= 16384, height <= 16384, width * height <= 32 * 1024 * 1024,
              width == Int(info[0]), height == Int(info[1]),
              let image = CGImageSourceCreateImageAtIndex(source, 0, [kCGImageSourceShouldCacheImmediately: true] as CFDictionary),
              image.bitsPerComponent == 8, [24, 32].contains(image.bitsPerPixel),
              let raw = image.dataProvider?.data, let pointer = CFDataGetBytePtr(raw) else { throw StudioError.message("atlasのPNG形式・寸法が不正です（8bit RGB/RGBA）。") }
        let alpha = image.alphaInfo
        let first = alpha == .first || alpha == .premultipliedFirst || alpha == .noneSkipFirst
        let hasAlpha = [.first, .last, .premultipliedFirst, .premultipliedLast].contains(alpha)
        let premultiplied = alpha == .premultipliedFirst || alpha == .premultipliedLast
        let little = image.bitmapInfo.intersection(.byteOrderMask) == .byteOrder32Little
        let stride = image.bitsPerPixel / 8
        var rgba = Data(count: width * height * 4)
        try rgba.withUnsafeMutableBytes { out in
            let dst = out.bindMemory(to: UInt8.self)
            let red = first ? 1 : 0
            let alphaIndex = first ? 0 : 3
            func index(_ i: Int) -> Int { little && stride == 4 ? 3 - i : i }
            let channels = [index(red), index(red + 1), index(red + 2)]
            for y in 0..<height {
                if y % 64 == 0 { try Task.checkCancellation(); try cancellation?.check() }
                for x in 0..<width {
                    let src = pointer + y * image.bytesPerRow + x * stride
                    let a: UInt8 = hasAlpha ? src[index(alphaIndex)] : 255
                    let i = (y * width + x) * 4
                    for channel in 0..<3 {
                        let value = src[channels[channel]]
                        dst[i + channel] = premultiplied && a > 0 ? UInt8(min(255, Int(value) * 255 / Int(a))) : value
                    }
                    dst[i + 3] = a
                }
            }
        }
        return SpinePage(bytes: rgba, width: width, height: height, pma: info[2] != 0, minFilter: info[3], magFilter: info[4], uWrap: info[5], vWrap: info[6])
    }
}

actor SpinePoseProvider {
    private static let budget = 256 * 1024 * 1024
    private var sessions: [String: SpineSession] = [:]
    private var order: [String] = []
    private var pinned = false
    func invalidate() { sessions.removeAll(); order.removeAll(); pinned = false }

    private func session(skeleton: URL, atlas: URL, cancellation: ExportCancellation? = nil) throws -> SpineSession {
        let key = skeleton.standardizedFileURL.path + "\n" + atlas.standardizedFileURL.path
        if let value = sessions[key] { order.removeAll { $0 == key }; order.append(key); return value }
        let value = try SpineSession(skeletonURL: skeleton, atlasURL: atlas, cancellation: cancellation)
        while sessions.values.reduce(value.cost, { $0 + $1.cost }) > Self.budget || sessions.count >= 16 {
            guard !pinned, let old = order.first else { throw StudioError.message("Spine素材キャッシュの上限を超えています。") }
            order.removeFirst(); sessions[old] = nil
        }
        sessions[key] = value; order.append(key); return value
    }

    func inspect(skeleton: URL, atlas: URL) throws -> (SpineAssetDescriptor, SpineDrawPacket) {
        let value = try session(skeleton: skeleton, atlas: atlas)
        let playback = SpinePlayback(animationName: value.descriptor.animations[0].name)
        return (value.descriptor, try value.packet(playback: playback, time: 0, bounds: value.descriptor.referenceBounds.rect))
    }

    func prepare(track: VisualTrack, projectURL: URL, cancellation: ExportCancellation?) throws {
        invalidate(); pinned = true
        for id in Set(track.visibleClips.compactMap(\.assetID)) {
            try cancellation?.check(); try Task.checkCancellation()
            guard let asset = track.asset(id), case let .spine(descriptor) = asset.kind else { continue }
            let value = try session(skeleton: asset.reference.resolve(projectURL: projectURL), atlas: descriptor.atlasReference.resolve(projectURL: projectURL), cancellation: cancellation)
            for clip in track.visibleClips where clip.assetID == id {
                guard case let .spine(playback) = clip.content else { throw StudioError.message("Spineの配置が不正です。") }
                try value.descriptor.features.validate(end: clip.sourceEnd)
                _ = try value.packet(playback: playback, time: playback.sourceIn, bounds: descriptor.referenceBounds.rect, cancellation: cancellation)
            }
        }
    }

    func layers(track: VisualTrack, projectURL: URL, time: Double, cancellation: ExportCancellation?) throws -> [VisualRenderLayer] {
        if !pinned {
            let visible = Set(track.visibleClips.compactMap { clip -> String? in
                guard let asset = track.asset(clip.assetID), let descriptor = asset.kind.spineDescriptor else { return nil }
                return asset.reference.resolve(projectURL: projectURL).standardizedFileURL.path + "\n" + descriptor.atlasReference.resolve(projectURL: projectURL).standardizedFileURL.path
            })
            sessions = sessions.filter { visible.contains($0.key) }; order.removeAll { !visible.contains($0) }
        }
        let active = track.active(at: time)
        let ids = Set(active.map(\.id))
        for value in sessions.values { value.retainActive(ids) }
        return try active.compactMap { clip in
            try Task.checkCancellation(); try cancellation?.check()
            guard case let .spine(playback) = clip.content, let asset = track.asset(clip.assetID), case let .spine(descriptor) = asset.kind else { return nil }
            let value = try session(skeleton: asset.reference.resolve(projectURL: projectURL), atlas: descriptor.atlasReference.resolve(projectURL: projectURL), cancellation: cancellation)
            try value.descriptor.features.validate(end: clip.sourceEnd)
            let packet = try value.packet(playback: playback, time: clip.sourceTime(at: time), bounds: descriptor.referenceBounds.rect,
                                          localTime: time - clip.start, clipID: clip.id, cancellation: cancellation)
            guard sessions.values.reduce(0, { $0 + $1.cost }) <= Self.budget else {
                value.retainActive([])
                throw StudioError.message("Spine素材キャッシュの上限を超えています。")
            }
            return VisualRenderLayer(clip: clip, spine: packet)
        }
    }
}
