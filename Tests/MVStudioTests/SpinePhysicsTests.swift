import XCTest
@testable import MVStudio

final class SpinePhysicsTests: XCTestCase {
    private typealias Object = [String: Any]

    private func model(_ url: URL) throws -> Object {
        var root = try XCTUnwrap(JSONSerialization.jsonObject(with: Data(contentsOf: url)) as? Object)
        root["bones"] = [["name": "root"], ["name": "child", "parent": "root", "length": 100]]
        root["constraints"] = [["name": "swing", "type": "physics", "rotate": 1, "bone": "child"]]
        var animations = try XCTUnwrap(root["animations"] as? Object)
        let keys: [Object] = [["time": 0.25], ["time": 0.75, "name": "after"]]
        animations["hide"] = ["slots": ["after": ["attachment": keys]]]
        root["animations"] = animations
        return root
    }

    func testInvalidPhysicsAndAttachments() throws {
        let (dir, json, _) = try SpineTestFixtures.make()
        defer { try? FileManager.default.removeItem(at: dir) }
        var root = try model(json)
        func validate() throws { _ = try SpineValidation.inspect(JSONSerialization.data(withJSONObject: root)) }
        try validate()
        let constraint = try XCTUnwrap((root["constraints"] as? [Object])?.first)
        for (key, value) in ["type": "ik", "bone": "unknown", "fps": 0, "mass": 0, "mix": true, "rotate": -1, "x": 1] as Object {
            var c = constraint
            c[key] = value
            root["constraints"] = [c]
            XCTAssertThrowsError(try validate(), key)
        }
        root["constraints"] = [constraint]
        for keys in [[["name": "missing"]], [["time": false]], [["time": 0.5], ["time": 0.4]], [["time": 1], ["time": 1.00000001]]] as [[Object]] {
            root["animations"] = ["bad": ["slots": ["after": ["attachment": keys]]]]
            XCTAssertThrowsError(try validate())
        }
    }

    func testThresholdSetupLoopAndPhysicsSeek() async throws {
        let (dir, json, atlas) = try SpineTestFixtures.make()
        defer { try? FileManager.default.removeItem(at: dir) }
        var root = try model(json)
        try JSONSerialization.data(withJSONObject: root).write(to: json)
        let provider = SpinePoseProvider()
        let (descriptor, initial) = try await provider.inspect(skeleton: json, atlas: atlas)
        let project = dir.appendingPathComponent("a.mvproject")
        var track = VisualTrack()
        let id = track.register(url: json, projectURL: project, kind: .spine(descriptor))
        var playback = SpinePlayback(animationName: "hide", loop: false)
        track.layers[0].clips = [VisualClip(assetID: id, start: 0, end: 10, content: .spine(playback))]
        func render(_ time: Double) async throws -> SpineDrawPacket {
            track.layers[0].clips[0].content = .spine(playback)
            let layers = try await provider.layers(track: track, projectURL: project, time: time, cancellation: nil)
            guard case let .spine(packet) = try XCTUnwrap(layers.first).source else { throw StudioError.message("No packet") }
            return packet
        }
        for t in [0.249, 0.25, 0.251, 0.749, 0.75, 0.751] {
            let p = try await render(t)
            XCTAssertEqual(p.indices.count, initial.indices.count - ((0.25..<0.75).contains(t) ? 6 : 0))
        }
        playback.loop = true
        let looped = try await render(1.125)
        XCTAssertEqual(looped.indices.count, initial.indices.count - 6)
        for w in [0.0, 0.49, 0.50, 0.51, 1] {
            playback.mode = .blend(SpineBlend(minimumAnimation: "move", maximumAnimation: "hide", baseWeight: w))
            let p = try await render(0.4)
            XCTAssertEqual(p.vertices.contains { $0.x > 150 }, w < 0.5, "weight \(w)")
        }
        playback = SpinePlayback(animationName: "rotate", loop: false)
        let direct = try await render(0.813)
        _ = try await render(0)
        for t in [0.1, 0.123, 0.125, 0.5, 0.5, 0.8, 0.813, 1.4, 0.813] {
            let p = try await render(t)
            if t == 0.813 { XCTAssertEqual(p.vertices.map(\.x), direct.vertices.map(\.x)) }
        }
        let end = try await render(1)
        let settled = try await render(9)
        playback.sourceIn = 0.5
        let trim = try await render(0.313)
        XCTAssertEqual(trim.vertices.map(\.x), direct.vertices.map(\.x))
        track.layers[0].clips[0].end = 3600
        XCTAssertThrowsError(try track.validate())
        track.layers[0].clips[0].end = 10
        root["constraints"] = nil
        try JSONSerialization.data(withJSONObject: root).write(to: json)
        await provider.invalidate()
        playback.sourceIn = 0
        let plain = try await render(1)
        func distance(_ p: SpineDrawPacket) -> Float {
            zip(p.vertices, plain.vertices).map { abs($0.x - $1.x) + abs($0.y - $1.y) }.max() ?? 0
        }
        XCTAssertGreaterThan(distance(end), 0.01)
        XCTAssertLessThan(distance(settled), distance(end))
    }
}
