import Foundation

enum SpineValidation {
    private typealias Object = [String: Any]

    static func inspect(_ data: Data) throws -> (String, SpineFeatures) {
        guard let root = try JSONSerialization.jsonObject(with: data) as? [String: Any],
              let header = root["skeleton"] as? [String: Any], let version = header["spine"] as? String, version.hasPrefix("4.3."),
              let bones = root["bones"] as? [[String: Any]], !bones.isEmpty, bones.count <= 4096,
              let slots = root["slots"] as? [[String: Any]], slots.count <= 4096,
              let skins = root["skins"] as? [[String: Any]], skins.count == 1, skins[0]["name"] as? String == "default",
              let animations = root["animations"] as? [String: Any], !animations.isEmpty else { throw StudioError.message("Spine 4.3 JSON・default skinの構成を確認してください。") }
        for key in ["ik", "transform", "path", "physics", "sliders"] where root[key] != nil { throw StudioError.message("Spineの制約は対応範囲外です: " + key) }
        for slot in slots where (slot["blend"] as? String ?? "normal") != "normal" || slot["dark"] != nil { throw StudioError.message("Spineの特殊ブレンド・tint blackは対応範囲外です。") }
        let features = try validateChannels(root, bones, slots, skins[0], animations)
        try validateGeometry(bones: bones, slots: slots, skins: skins)
        return (version, features)
    }

    private static func validateGeometry(bones: [Object], slots: [Object], skins: [Object]) throws {
        func reject() throws -> Never { throw StudioError.message("Spineのボーン・頂点・参照が不正です。") }
        var boneNames = Set<String>()
        for bone in bones {
            guard let name = bone["name"] as? String, !name.isEmpty, boneNames.insert(name).inserted else { try reject() }
            if let parent = bone["parent"] as? String, parent == name || !boneNames.contains(parent) { try reject() }
        }
        var slotNames = Set<String>()
        for slot in slots {
            guard let name = slot["name"] as? String, slotNames.insert(name).inserted,
                  let bone = slot["bone"] as? String, boneNames.contains(bone) else { try reject() }
        }
        guard let attachments = skins[0]["attachments"] as? [String: [String: [String: Any]]] else { try reject() }
        var total = 0
        for (slot, values) in attachments {
            guard slotNames.contains(slot) else { try reject() }
            for (_, value) in values {
                let type = value["type"] as? String ?? "region"
                guard ["region", "mesh", "clipping"].contains(type), value["sequence"] == nil else { throw StudioError.message("Spine attachmentの形式は対応範囲外です。") }
                if type == "region" {
                    guard let w = value["width"] as? Double, let h = value["height"] as? Double, w > 0, h > 0 else { try reject() }
                    continue
                }
                guard let vertices = value["vertices"] as? [Double], vertices.allSatisfy(\.isFinite) else { try reject() }
                let count: Int
                if type == "mesh" {
                    guard let uvs = value["uvs"] as? [Double], uvs.count % 2 == 0, uvs.allSatisfy(\.isFinite),
                          let triangles = value["triangles"] as? [Int], triangles.count % 3 == 0,
                          triangles.allSatisfy({ $0 >= 0 && $0 < uvs.count / 2 }) else { try reject() }
                    count = uvs.count / 2
                } else {
                    guard let n = value["vertexCount"] as? Int, n >= 3 else { try reject() }; count = n
                    if let end = value["end"] as? String, !slotNames.contains(end) { try reject() }
                }
                total += count
                guard count > 0, count <= 65535, total <= 1000000 else { try reject() }
                if vertices.count != count * 2 {
                    var i = 0
                    for _ in 0..<count {
                        guard i < vertices.count, vertices[i] >= 1, vertices[i] <= Double(bones.count), vertices[i].rounded() == vertices[i] else { try reject() }
                        let influences = Int(vertices[i]); i += 1; var weight = 0.0
                        for _ in 0..<influences {
                            guard i + 4 <= vertices.count, vertices[i] >= 0, vertices[i] < Double(bones.count), vertices[i].rounded() == vertices[i], vertices[i+3] >= 0 else { try reject() }
                            weight += vertices[i+3]; i += 4
                        }
                        guard abs(weight-1) < 0.001 else { try reject() }
                    }
                    guard i == vertices.count else { try reject() }
                }
            }
        }
    }

    private static func number(_ value: Any?) -> Float? {
        guard let n = value as? NSNumber, CFGetTypeID(n) != CFBooleanGetTypeID(), n.floatValue.isFinite else { return nil }
        return n.floatValue
    }

    private static func validatePhysics(_ constraints: [Object], boneNames: Set<String>,
                                        issue: (String, String) -> Void) -> Int {
        var hz = 60
        var names = Set<String>()
        let allowed: Set<String> = ["name", "type", "bone", "rotate", "inertia", "strength", "damping", "mix", "fps", "mass", "limit", "wind", "gravity"]
        for (i, c) in constraints.enumerated() {
            let path = "constraints[\(i)]"
            guard c["type"] as? String == "physics", Set(c.keys).isSubset(of: allowed),
                  let name = c["name"] as? String, !name.isEmpty, names.insert(name).inserted,
                  let bone = c["bone"] as? String, boneNames.contains(bone),
                  let rotate = number(c["rotate"]), rotate > 0, rotate <= 1 else {
                issue("回転の物理制約と対象ボーンを確認してください", path)
                continue
            }
            for key in c.keys where !["name", "type", "bone", "rotate"].contains(key) {
                let field = path + "." + key
                guard let n = number(c[key]) else { issue("物理設定の数値が不正です", field); continue }
                let valid: Bool
                switch key {
                case "fps":
                    valid = (1...120).contains(n) && (c[key] as? Double) == Double(n.rounded())
                    if valid { hz = max(hz, Int(n)) }
                case "mass": valid = n > 0 && (1 / n).isFinite
                case "strength", "limit": valid = n >= 0
                case "mix", "damping", "inertia": valid = (0...1).contains(n)
                default: valid = true
                }
                if !valid { issue("物理設定が範囲外です", field) }
            }
        }
        return hz
    }

    private static func validateChannels(_ root: Object, _ bones: [Object], _ slots: [Object],
                                         _ skin: Object, _ animations: Object) throws -> SpineFeatures {
        let boneNames = Set(bones.compactMap { $0["name"] as? String })
        let slotNames = Set(slots.compactMap { $0["name"] as? String })
        guard let attachments = skin["attachments"] as? [String: [String: Object]],
              let constraints = (root["constraints"] ?? []) as? [Object], constraints.count <= 64 else {
            throw StudioError.message("Spineのスキンまたは制約一覧が不正です（制約は最大64件）。")
        }
        var issues: [String: (path: String, count: Int)] = [:]
        func issue(_ reason: String, _ path: String) {
            issues[reason, default: (path, 0)].count += 1
        }
        var features = SpineFeatures()
        features.physicsCount = constraints.count
        features.instanceCost = 4096 + (bones.count + slots.count + constraints.count) * 1024
        features.hz = validatePhysics(constraints, boneNames: boneNames, issue: issue)
        func checkAttachment(_ raw: Any?, slot: String, path: String) {
            guard let raw else { return }
            guard let name = raw as? String, !name.isEmpty, attachments[slot]?[name] != nil else {
                issue("表示パーツの参照が不正です", path + "." + (raw as? String ?? "name"))
                return
            }
        }
        for slot in slots {
            if let name = slot["name"] as? String {
                checkAttachment(slot["attachment"], slot: name, path: "slots." + name)
            }
        }
        var switched = Set<String>()
        var keyCount = 0
        for name in animations.keys.sorted() {
            let path = "animations." + name
            guard !name.isEmpty, let animation = animations[name] as? Object,
                  Set(animation.keys).isSubset(of: ["bones", "slots"]) else {
                issue("未対応のアニメーションです", path); continue
            }
            for group in ["bones", "slots"] {
                guard let raw = animation[group] else { continue }
                guard let targets = raw as? [String: Object] else { issue("タイムラインが不正です", path + "." + group); continue }
                let isSlot = group == "slots"
                for (target, channels) in targets {
                    let prefix = path + "." + group + "." + target
                    guard (isSlot ? slotNames : boneNames).contains(target) else { issue("参照先がありません", prefix); continue }
                    for (channel, rawKeys) in channels {
                        let field = prefix + "." + channel
                        guard isSlot ? channel == "attachment" : ["rotate","translate","translatex","translatey"].contains(channel),
                              let keys = rawKeys as? [Object], !keys.isEmpty else {
                            issue("未対応または空のキー列です", field); continue
                        }
                        if isSlot { switched.insert(target) }
                        keyCount += keys.count
                        guard keyCount <= 1_000_000 else { throw StudioError.message("Spineのキー数は合計100万件以内にしてください。") }
                        var previous: Float = -1
                        for (i, key) in keys.enumerated() {
                            guard let t = number(key["time"] ?? 0), t >= 0, t > previous else {
                                issue("キー時刻が不正です", field + "[\(i)]"); continue
                            }
                            previous = t
                            if isSlot {
                                if !Set(key.keys).isSubset(of: ["time", "name"]) { issue("表示キーが不正です", field) }
                                checkAttachment(key["name"], slot: target, path: field + "[\(i)]")
                            }
                        }
                    }
                }
            }
        }
        guard issues.isEmpty else {
            throw StudioError.message(issues.keys.sorted().map { reason in
                let entry = issues[reason]!
                return "\(reason)（\(entry.count)件）\(entry.path)"
            }.joined(separator: "\n"))
        }
        features.slotCount = switched.count
        return features
    }
}
