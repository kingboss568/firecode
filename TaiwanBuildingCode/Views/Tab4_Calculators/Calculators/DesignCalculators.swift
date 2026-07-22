//
//  DesignCalculators.swift
//  設計篇剩餘 7 個計算器（stair, parking, height, openspace, setback, corridor, railing）
//

import SwiftUI

// MARK: - 4. 樓梯級高/級深/淨寬

struct StairCalculatorView: View {
    enum Usage: String, CaseIterable, Identifiable {
        case residential = "住宅"
        case office      = "辦公室/商場"
        case school      = "學校"
        case theater     = "戲院/集會"
        var id: String { rawValue }

        // (max級高 cm, min級深 cm, min淨寬 cm)
        var limits: (Double, Double, Double) {
            switch self {
            case .residential: return (20, 24, 75)
            case .office:      return (18, 26, 120)
            case .school:      return (16, 26, 140)
            case .theater:     return (19, 26, 140)
            }
        }
    }

    @State private var usage: Usage = .residential
    @State private var riser: String = ""    // 級高 cm
    @State private var tread: String = ""    // 級深 cm
    @State private var width: String = ""    // 淨寬 cm

    private var r: Double { Double(riser) ?? 0 }
    private var t: Double { Double(tread) ?? 0 }
    private var w: Double { Double(width) ?? 0 }

    var body: some View {
        Form {
            Section("用途別") {
                Picker("用途", selection: $usage) {
                    ForEach(Usage.allCases) { Text($0.rawValue).tag($0) }
                }
            }

            Section("輸入（cm）") {
                LabeledNumberField(label: "級高",   value: $riser, unit: "cm")
                LabeledNumberField(label: "級深",   value: $tread, unit: "cm")
                LabeledNumberField(label: "淨寬",   value: $width, unit: "cm")
            }

            Section("檢核結果") {
                let (mr, mt, mw) = usage.limits
                ResultRow(label: "級高 ≤ \(Int(mr))cm", value: String(format: "%.1f cm", r),
                          status: r > 0 ? (r <= mr ? .pass : .fail) : .pending)
                ResultRow(label: "級深 ≥ \(Int(mt))cm", value: String(format: "%.1f cm", t),
                          status: t > 0 ? (t >= mt ? .pass : .fail) : .pending)
                ResultRow(label: "淨寬 ≥ \(Int(mw))cm", value: String(format: "%.1f cm", w),
                          status: w > 0 ? (w >= mw ? .pass : .fail) : .pending)
            }

            Section("依據") {
                Text("建築技術規則建築設計施工編 §33").font(.caption)
            }

            DisclaimerSection()
        }
    }
}

// MARK: - 5. 停車位數量

struct ParkingCalculatorView: View {
    enum Usage: String, CaseIterable, Identifiable {
        case residential = "住宅"
        case office      = "辦公室"
        case retail      = "零售/商場"
        case school      = "學校"
        case medical     = "醫療"
        var id: String { rawValue }

        // 每 X 平方公尺 1 個汽車位（依設計施工編 §59）
        var floorPerCar: Double {
            switch self {
            case .residential: return 150
            case .office:      return 100
            case .retail:      return 100
            case .school:      return 200
            case .medical:     return 100
            }
        }

        // 每 X 平方公尺 1 個機車位（粗估）
        var floorPerMoto: Double { floorPerCar / 2 }
    }

    @State private var usage: Usage = .residential
    @State private var floorArea: String = ""

    private var area: Double { Double(floorArea) ?? 0 }

    var body: some View {
        Form {
            Section("用途別") {
                Picker("用途", selection: $usage) {
                    ForEach(Usage.allCases) { Text($0.rawValue).tag($0) }
                }
            }
            Section("輸入") {
                LabeledNumberField(label: "總樓地板面積", value: $floorArea, unit: "㎡")
            }
            Section("應設停車位") {
                let cars  = ceil(area / usage.floorPerCar)
                let motos = ceil(area / usage.floorPerMoto)
                ResultRow(label: "汽車位",   value: String(format: "%.0f 位", cars),  status: .pass)
                ResultRow(label: "機車位",   value: String(format: "%.0f 位", motos), status: .pass)
                ResultRow(label: "裝卸車位", value: area >= 1500 ? "至少 1 位" : "免設",
                          status: area > 0 ? .pass : .pending)
            }
            Section("依據") {
                Text("建築技術規則建築設計施工編 §59")
                    .font(.caption)
            }
            DisclaimerSection()
        }
    }
}

// MARK: - 6. 建築物高度

struct HeightCalculatorView: View {
    @State private var roadWidth: String = "8"   // 前面道路寬 m
    @State private var setback: String = ""      // 退縮距離 m
    @State private var bldgHeight: String = ""   // 擬建高度 m

    private var rw: Double { Double(roadWidth) ?? 0 }
    private var sb: Double { Double(setback) ?? 0 }
    private var bh: Double { Double(bldgHeight) ?? 0 }
    /// 簡化：高度 ≤ 1.5 ×（前面道路寬 + 退縮）— 一般道路斜線管制
    private var maxAllowed: Double { 1.5 * (rw + sb) }

    var body: some View {
        Form {
            Section("輸入") {
                LabeledNumberField(label: "前面道路寬", value: $roadWidth, unit: "m")
                LabeledNumberField(label: "建築線退縮", value: $setback,   unit: "m")
                LabeledNumberField(label: "擬建高度",   value: $bldgHeight,unit: "m")
            }
            Section("計算結果") {
                ResultRow(label: "斜線管制上限", value: String(format: "%.2f m", maxAllowed))
                ResultRow(label: "高度檢核", value: String(format: "%.2f m", bh),
                          status: bh > 0 ? (bh <= maxAllowed ? .pass : .fail) : .pending)
            }
            Section("公式") {
                Text("高度 ≤ 1.5 × (前面道路寬 + 建築線退縮)")
            }
            Section("依據") {
                Text("建築技術規則建築設計施工編 §164").font(.caption)
            }
            DisclaimerSection()
        }
    }
}

// MARK: - 7. 法定空地

struct OpenSpaceCalculatorView: View {
    @State private var siteArea: String = ""
    @State private var legalBCR: String = "45"

    private var s: Double { Double(siteArea) ?? 0 }
    private var b: Double { Double(legalBCR) ?? 0 }
    private var openArea: Double { s * (100 - b) / 100 }

    var body: some View {
        Form {
            Section("輸入") {
                LabeledNumberField(label: "基地面積", value: $siteArea, unit: "㎡")
                LabeledNumberField(label: "法定建蔽率", value: $legalBCR, unit: "%")
            }
            Section("計算結果") {
                ResultRow(label: "應留法定空地", value: String(format: "%.2f ㎡", openArea), status: .pass)
                ResultRow(label: "可建築面積", value: String(format: "%.2f ㎡", s - openArea), status: .pass)
            }
            Section("公式") { Text("法定空地 = 基地面積 × (1 − 建蔽率)") }
            Section("依據") { Text("建築技術規則建築設計施工編 §15").font(.caption) }
            DisclaimerSection()
        }
    }
}

// MARK: - 8. 退縮距離

struct SetbackCalculatorView: View {
    @State private var roadWidth: String = "8"
    @State private var sideWidth: String = ""

    private var rw: Double { Double(roadWidth) ?? 0 }
    private var sw: Double { Double(sideWidth) ?? 0 }
    /// 簡化：道路寬 ≥ 8m 免退縮；< 8m 則退縮 (8 − 道路寬) / 2
    private var frontSetback: Double { rw >= 8 ? 0 : (8 - rw) / 2 }
    private var sideSetback: Double { sw >= 4 ? 0 : (4 - sw) / 2 }

    var body: some View {
        Form {
            Section("輸入") {
                LabeledNumberField(label: "前面道路寬", value: $roadWidth, unit: "m")
                LabeledNumberField(label: "側面通路寬", value: $sideWidth, unit: "m")
            }
            Section("應退縮距離") {
                ResultRow(label: "前面退縮", value: String(format: "%.2f m", frontSetback), status: .pass)
                ResultRow(label: "側面退縮", value: String(format: "%.2f m", sideSetback),  status: .pass)
            }
            Section("依據") {
                Text("建築技術規則建築設計施工編 §164-1").font(.caption)
                Text("注意：實際退縮須查當地都計細部設計規範").font(.caption2).foregroundStyle(.secondary)
            }
            DisclaimerSection()
        }
    }
}

// MARK: - 9. 走廊淨寬

struct CorridorCalculatorView: View {
    enum Use: String, CaseIterable, Identifiable {
        case residential = "住宅"
        case office      = "辦公"
        case school      = "學校"
        case medical     = "醫療"
        case theater     = "戲院/集會"
        var id: String { rawValue }

        // (兩側居室最小淨寬, 單側居室最小淨寬) cm
        var minWidth: (Double, Double) {
            switch self {
            case .residential: return (90, 75)
            case .office:      return (160, 120)
            case .school:      return (240, 180)
            case .medical:     return (160, 120)
            case .theater:     return (160, 120)
            }
        }
    }

    @State private var use: Use = .office
    @State private var bothSide: Bool = true
    @State private var corridor: String = ""

    private var w: Double { Double(corridor) ?? 0 }

    var body: some View {
        Form {
            Section("用途別") {
                Picker("用途", selection: $use) {
                    ForEach(Use.allCases) { Text($0.rawValue).tag($0) }
                }
                Toggle("兩側皆有居室", isOn: $bothSide)
            }
            Section("輸入") {
                LabeledNumberField(label: "走廊淨寬", value: $corridor, unit: "cm")
            }
            Section("檢核結果") {
                let req = bothSide ? use.minWidth.0 : use.minWidth.1
                ResultRow(label: "最小淨寬 ≥ \(Int(req))cm",
                          value: String(format: "%.1f cm", w),
                          status: w > 0 ? (w >= req ? .pass : .fail) : .pending)
            }
            Section("依據") { Text("建築技術規則建築設計施工編 §31").font(.caption) }
            DisclaimerSection()
        }
    }
}

// MARK: - 10. 欄杆/女兒牆高度

struct RailingCalculatorView: View {
    enum Position: String, CaseIterable, Identifiable {
        case railing  = "陽台/樓梯欄杆"
        case parapet  = "屋頂女兒牆"
        case landing  = "樓梯平台欄杆"
        var id: String { rawValue }

        var minHeight: Double {
            switch self {
            case .railing: return 110
            case .parapet: return 110
            case .landing: return 110
            }
        }
    }

    @State private var pos: Position = .railing
    @State private var height: String = ""
    @State private var verticalGap: String = ""

    private var h: Double { Double(height) ?? 0 }
    private var g: Double { Double(verticalGap) ?? 0 }

    var body: some View {
        Form {
            Section("位置") {
                Picker("位置", selection: $pos) {
                    ForEach(Position.allCases) { Text($0.rawValue).tag($0) }
                }
            }
            Section("輸入") {
                LabeledNumberField(label: "高度", value: $height, unit: "cm")
                LabeledNumberField(label: "垂直桿件間距", value: $verticalGap, unit: "cm")
            }
            Section("檢核結果") {
                ResultRow(label: "高度 ≥ \(Int(pos.minHeight))cm",
                          value: String(format: "%.1f cm", h),
                          status: h > 0 ? (h >= pos.minHeight ? .pass : .fail) : .pending)
                ResultRow(label: "垂直間距 ≤ 10cm（防兒童穿越）",
                          value: String(format: "%.1f cm", g),
                          status: g > 0 ? (g <= 10 ? .pass : .warn) : .pending)
            }
            Section("依據") { Text("建築技術規則建築設計施工編 §38 / §99").font(.caption) }
            DisclaimerSection()
        }
    }
}
