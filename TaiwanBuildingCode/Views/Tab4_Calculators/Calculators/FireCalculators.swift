//
//  FireCalculators.swift
//  防火避難 5 個計算器（firezone, stairdist, evacdist, elevemerg, firedoor）
//

import SwiftUI

// MARK: - 11. 防火區劃面積

struct FireZoneCalculatorView: View {
    @State private var floorArea: String = ""
    private var a: Double { Double(floorArea) ?? 0 }
    /// 標準：每 1500 ㎡ 一區劃
    private var zonesNeeded: Double { ceil(a / 1500) }
    private var status: ResultStatus { a > 0 && a <= 1500 ? .pass : (a > 1500 ? .warn : .pending) }

    var body: some View {
        Form {
            Section("輸入") {
                LabeledNumberField(label: "本層樓地板面積", value: $floorArea, unit: "㎡")
            }
            Section("計算結果") {
                ResultRow(label: "應分區劃數", value: String(format: "%.0f 區", zonesNeeded), status: status)
                ResultRow(label: "標準上限", value: "每區 ≤ 1500 ㎡")
            }
            Section("依據") {
                Text("建築技術規則建築設計施工編 §79").font(.caption)
                Text("特別場所、地下室、停車場另有規定。").font(.caption2).foregroundStyle(.secondary)
            }
            DisclaimerSection()
        }
    }
}

// MARK: - 12. 安全梯間距 / 任一點到安全梯距離

struct StairDistanceCalculatorView: View {
    enum Construct: String, CaseIterable, Identifiable {
        case fireResistive = "防火構造"
        case nonFire       = "非防火構造"
        var id: String { rawValue }
        var maxDistance: Double { self == .fireResistive ? 40 : 30 }
    }

    @State private var construct: Construct = .fireResistive
    @State private var distance: String = ""
    private var d: Double { Double(distance) ?? 0 }

    var body: some View {
        Form {
            Section("構造類別") {
                Picker("構造", selection: $construct) {
                    ForEach(Construct.allCases) { Text($0.rawValue).tag($0) }
                }
            }
            Section("輸入") {
                LabeledNumberField(label: "任一點至安全梯距離", value: $distance, unit: "m")
            }
            Section("檢核") {
                ResultRow(label: "≤ \(Int(construct.maxDistance))m",
                          value: String(format: "%.1f m", d),
                          status: d > 0 ? (d <= construct.maxDistance ? .pass : .fail) : .pending)
            }
            Section("依據") { Text("建築技術規則建築設計施工編 §96").font(.caption) }
            DisclaimerSection()
        }
    }
}

// MARK: - 13. 避難步行距離

struct EvacDistanceCalculatorView: View {
    enum Use: String, CaseIterable, Identifiable {
        case residential = "住宅"
        case theater     = "戲院/集會"
        case office      = "辦公"
        case school      = "學校"
        case medical     = "醫療/福利"
        var id: String { rawValue }

        // (防火構造距離 m, 非防火構造距離 m)
        var maxDistance: (Double, Double) {
            switch self {
            case .residential: return (50, 30)
            case .theater:     return (30, 20)
            case .office:      return (50, 30)
            case .school:      return (50, 30)
            case .medical:     return (30, 20)
            }
        }
    }

    @State private var use: Use = .office
    @State private var fireResistive: Bool = true
    @State private var distance: String = ""
    private var d: Double { Double(distance) ?? 0 }

    var body: some View {
        Form {
            Section("用途與構造") {
                Picker("用途", selection: $use) {
                    ForEach(Use.allCases) { Text($0.rawValue).tag($0) }
                }
                Toggle("防火構造", isOn: $fireResistive)
            }
            Section("輸入") {
                LabeledNumberField(label: "至樓梯/出口距離", value: $distance, unit: "m")
            }
            Section("檢核") {
                let max = fireResistive ? use.maxDistance.0 : use.maxDistance.1
                ResultRow(label: "≤ \(Int(max))m",
                          value: String(format: "%.1f m", d),
                          status: d > 0 ? (d <= max ? .pass : .fail) : .pending)
            }
            Section("依據") { Text("建築技術規則建築設計施工編 §93").font(.caption) }
            DisclaimerSection()
        }
    }
}

// MARK: - 14. 緊急昇降機規格

struct EmergencyElevatorCalculatorView: View {
    @State private var bldgHeight: String = ""
    @State private var floorArea: String = ""

    private var h: Double { Double(bldgHeight) ?? 0 }
    private var a: Double { Double(floorArea) ?? 0 }
    private var required: Bool { h >= 31 }
    /// >31m 必設，>1500㎡ 加 1 部
    private var elevatorCount: Int {
        guard required else { return 0 }
        if a <= 1500 { return 1 }
        return Int(ceil((a - 1500) / 3000)) + 1
    }

    var body: some View {
        Form {
            Section("輸入") {
                LabeledNumberField(label: "建築物高度", value: $bldgHeight, unit: "m")
                LabeledNumberField(label: "最大層樓地板", value: $floorArea, unit: "㎡")
            }
            Section("檢核結果") {
                ResultRow(label: "是否必設", value: required ? "是 (>31m)" : "免設",
                          status: required ? .warn : .pass)
                if required {
                    ResultRow(label: "最少設置部數", value: "\(elevatorCount) 部", status: .pass)
                    ResultRow(label: "規格要求", value: "≥ 17 人乘載 / 60s 全程")
                }
            }
            Section("依據") { Text("建築技術規則建築設計施工編 §107").font(.caption) }
            DisclaimerSection()
        }
    }
}

// MARK: - 15. 防火門寬度

struct FireDoorCalculatorView: View {
    enum Width: String, CaseIterable, Identifiable {
        case w90 = "≥ 90cm 單扇"
        case w120 = "≥ 120cm 雙扇"
        var id: String { rawValue }
    }

    @State private var width: String = ""
    @State private var bothDirection: Bool = true
    @State private var autoClose: Bool = true

    private var w: Double { Double(width) ?? 0 }

    var body: some View {
        Form {
            Section("輸入") {
                LabeledNumberField(label: "門寬", value: $width, unit: "cm")
                Toggle("雙向開啟（避難方向）", isOn: $bothDirection)
                Toggle("具自動關閉裝置", isOn: $autoClose)
            }
            Section("檢核") {
                ResultRow(label: "寬度 ≥ 90cm",
                          value: String(format: "%.1f cm", w),
                          status: w > 0 ? (w >= 90 ? .pass : .fail) : .pending)
                ResultRow(label: "雙向開啟", value: bothDirection ? "✓" : "✗",
                          status: bothDirection ? .pass : .fail)
                ResultRow(label: "自動關閉", value: autoClose ? "✓" : "✗",
                          status: autoClose ? .pass : .fail)
            }
            Section("依據") { Text("建築技術規則建築設計施工編 §76 / §98").font(.caption) }
            DisclaimerSection()
        }
    }
}
