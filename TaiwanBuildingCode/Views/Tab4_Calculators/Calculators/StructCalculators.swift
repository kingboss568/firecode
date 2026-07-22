//
//  StructCalculators.swift
//  構造篇 7 個計算器（liveload, rebarcov, beamdepth, column, wind, seismic, loadcheck）
//

import SwiftUI

// MARK: - 16. 活載重對照

struct LiveLoadCalculatorView: View {
    enum Use: String, CaseIterable, Identifiable {
        case residential = "住宅"
        case office      = "辦公"
        case retail      = "零售"
        case theater     = "戲院/集會"
        case storage     = "倉庫"
        case parking     = "停車場"
        case roof        = "屋頂(可用)"
        var id: String { rawValue }

        // kgf/㎡（依構造編 §17）
        var liveLoad: Double {
            switch self {
            case .residential: return 200
            case .office:      return 250
            case .retail:      return 300
            case .theater:     return 400
            case .storage:     return 500
            case .parking:     return 250
            case .roof:        return 150
            }
        }
    }

    @State private var use: Use = .office

    var body: some View {
        Form {
            Section("用途別") {
                Picker("用途", selection: $use) {
                    ForEach(Use.allCases) { Text($0.rawValue).tag($0) }
                }
            }
            Section("查表結果") {
                ResultRow(label: "活載重", value: "\(Int(use.liveLoad)) kgf/㎡", status: .pass)
                ResultRow(label: "= 換算 kN/㎡",
                          value: String(format: "%.2f kN/㎡", use.liveLoad * 9.8 / 1000))
            }
            Section("依據") { Text("建築技術規則建築構造編 §17").font(.caption) }
            DisclaimerSection()
        }
    }
}

// MARK: - 17. 鋼筋保護層

struct RebarCoverCalculatorView: View {
    enum Position: String, CaseIterable, Identifiable {
        case slab        = "版（受拉側）"
        case beam        = "樑/柱"
        case foundation  = "基礎"
        case wallExt     = "外牆/暴露面"
        case wallInt     = "內牆"
        var id: String { rawValue }

        var minCover: Double {
            switch self {
            case .slab:       return 2.0
            case .beam:       return 4.0
            case .foundation: return 7.0
            case .wallExt:    return 4.0
            case .wallInt:    return 2.0
            }
        }
    }

    @State private var pos: Position = .beam
    @State private var actual: String = ""
    private var c: Double { Double(actual) ?? 0 }

    var body: some View {
        Form {
            Section("構件位置") {
                Picker("位置", selection: $pos) {
                    ForEach(Position.allCases) { Text($0.rawValue).tag($0) }
                }
            }
            Section("輸入") {
                LabeledNumberField(label: "實際保護層", value: $actual, unit: "cm")
            }
            Section("檢核") {
                ResultRow(label: "≥ \(String(format: "%.1f", pos.minCover)) cm",
                          value: String(format: "%.1f cm", c),
                          status: c > 0 ? (c >= pos.minCover ? .pass : .fail) : .pending)
            }
            Section("依據") { Text("建築技術規則建築構造編 §354").font(.caption) }
            DisclaimerSection()
        }
    }
}

// MARK: - 18. 樑深初算

struct BeamDepthCalculatorView: View {
    @State private var span: String = ""    // 跨度 m
    @State private var ratio: Double = 12   // 跨度比

    private var s: Double { Double(span) ?? 0 }
    private var depthMin: Double { s / 15 * 100 }   // cm
    private var depthSuggest: Double { s / ratio * 100 }
    private var depthMax: Double { s / 10 * 100 }

    var body: some View {
        Form {
            Section("輸入") {
                LabeledNumberField(label: "跨度", value: $span, unit: "m")
                VStack(alignment: .leading) {
                    Text("跨度比（越小樑越深）：\(Int(ratio))")
                    Slider(value: $ratio, in: 10...20, step: 1)
                }
            }
            Section("初估樑深範圍（cm）") {
                ResultRow(label: "建議下限 (L/15)", value: String(format: "%.0f cm", depthMin))
                ResultRow(label: "建議值",         value: String(format: "%.0f cm", depthSuggest), status: .pass)
                ResultRow(label: "上限 (L/10)",   value: String(format: "%.0f cm", depthMax))
            }
            Section("經驗式") {
                Text("樑深 ≈ 跨度 ÷ (10 ~ 20)")
                Text("RC 一般取 L/12 ~ L/15；鋼骨取 L/20 ~ L/30")
                    .font(.caption).foregroundStyle(.secondary)
            }
            Section("依據") {
                Text("結構工程經驗式（非法定值，正式設計需結構技師簽證）")
                    .font(.caption2).foregroundStyle(.secondary)
            }
            DisclaimerSection()
        }
    }
}

// MARK: - 19. 柱斷面初算

struct ColumnCalculatorView: View {
    @State private var floors: String = "5"          // 樓層數
    @State private var loadPerFloor: String = "1000" // 每樓荷重 kgf/㎡
    @State private var tribArea: String = "30"       // 影響面積 ㎡
    @State private var allowableStress: String = "200" // RC 容許 kgf/cm²

    private var n: Double { Double(floors) ?? 0 }
    private var p: Double { Double(loadPerFloor) ?? 0 }
    private var a: Double { Double(tribArea) ?? 0 }
    private var f: Double { Double(allowableStress) ?? 0 }
    private var totalLoad: Double { n * p * a }      // kgf
    private var areaCm2: Double { f > 0 ? totalLoad / f : 0 }
    private var sideCm: Double { sqrt(areaCm2) }

    var body: some View {
        Form {
            Section("輸入") {
                LabeledNumberField(label: "支撐樓層數", value: $floors, unit: "層")
                LabeledNumberField(label: "每樓總荷重", value: $loadPerFloor, unit: "kgf/㎡")
                LabeledNumberField(label: "影響面積", value: $tribArea, unit: "㎡")
                LabeledNumberField(label: "容許應力", value: $allowableStress, unit: "kgf/cm²")
            }
            Section("計算結果") {
                ResultRow(label: "總軸力", value: String(format: "%.0f kgf", totalLoad))
                ResultRow(label: "需要斷面積", value: String(format: "%.0f cm²", areaCm2))
                ResultRow(label: "建議方柱邊長", value: String(format: "%.0f × %.0f cm", sideCm, sideCm),
                          status: .pass)
            }
            Section("依據") {
                Text("結構工程初估式：A = N / σ")
                    .font(.caption2).foregroundStyle(.secondary)
            }
            DisclaimerSection()
        }
    }
}

// MARK: - 20. 風壓力簡算

struct WindCalculatorView: View {
    @State private var windSpeed: String = "42.5" // m/s（台北 50年回歸期）
    @State private var height: String = ""        // m
    @State private var area: String = ""          // ㎡

    private var v: Double { Double(windSpeed) ?? 0 }
    private var h: Double { Double(height) ?? 0 }
    private var a: Double { Double(area) ?? 0 }
    /// 簡化：q = 0.5 × ρ × V² (kgf/m²，ρ=0.125 kg·s²/m⁴)
    private var basicQ: Double { 0.0613 * v * v }
    private var heightFactor: Double { max(1, pow(h / 10, 0.32)) }
    private var pressure: Double { basicQ * heightFactor }
    private var force: Double { pressure * a }

    var body: some View {
        Form {
            Section("輸入") {
                LabeledNumberField(label: "設計風速", value: $windSpeed, unit: "m/s")
                LabeledNumberField(label: "建築高度", value: $height, unit: "m")
                LabeledNumberField(label: "受風面積", value: $area, unit: "㎡")
            }
            Section("計算結果") {
                ResultRow(label: "基本風壓",   value: String(format: "%.1f kgf/㎡", basicQ))
                ResultRow(label: "高度修正係數", value: String(format: "%.2f", heightFactor))
                ResultRow(label: "設計風壓",   value: String(format: "%.1f kgf/㎡", pressure), status: .pass)
                ResultRow(label: "總風力",     value: String(format: "%.0f kgf", force), status: .pass)
            }
            Section("依據") { Text("建築技術規則建築構造編 §43").font(.caption) }
            DisclaimerSection()
        }
    }
}

// MARK: - 21. 地震力簡算

struct SeismicCalculatorView: View {
    @State private var Z: String = "0.33"  // 地震分區係數
    @State private var I: String = "1.0"   // 用途係數
    @State private var W: String = ""      // 總重 tf
    @State private var C: String = "0.4"   // 反應譜係數
    @State private var R: String = "4.0"   // 韌性比

    private var z: Double { Double(Z) ?? 0 }
    private var i: Double { Double(I) ?? 0 }
    private var w: Double { Double(W) ?? 0 }
    private var c: Double { Double(C) ?? 0 }
    private var r: Double { Double(R) ?? 1 }
    private var V: Double { z * i * w * c / r }

    var body: some View {
        Form {
            Section("輸入") {
                LabeledNumberField(label: "Z 地震分區係數", value: $Z, unit: "")
                LabeledNumberField(label: "I 用途係數",     value: $I, unit: "")
                LabeledNumberField(label: "W 總重",         value: $W, unit: "tf")
                LabeledNumberField(label: "C 反應譜係數",   value: $C, unit: "")
                LabeledNumberField(label: "R 韌性比",       value: $R, unit: "")
            }
            Section("計算結果") {
                ResultRow(label: "底部水平剪力 V = ZIWC/R",
                          value: String(format: "%.2f tf", V), status: .pass)
                ResultRow(label: "= V/W (剪力係數)",
                          value: w > 0 ? String(format: "%.3f", V / w) : "—")
            }
            Section("常見值") {
                Text("台北 Z=0.33 / 台南 Z=0.42 / 一般建築 I=1.0 / 學校醫院 I=1.5")
                    .font(.caption2).foregroundStyle(.secondary)
            }
            Section("依據") { Text("建築物耐震設計規範").font(.caption) }
            DisclaimerSection()
        }
    }
}

// MARK: - 22. 樓地板載重檢核

struct LoadCheckCalculatorView: View {
    @State private var dead: String = ""    // 靜載重 kgf/㎡
    @State private var live: String = ""    // 活載重 kgf/㎡
    @State private var allowable: String = "" // 容許 kgf/㎡

    private var d: Double { Double(dead) ?? 0 }
    private var l: Double { Double(live) ?? 0 }
    private var a: Double { Double(allowable) ?? 0 }
    private var total: Double { d + l }
    private var ratio: Double { a > 0 ? total / a * 100 : 0 }
    private var status: ResultStatus {
        if a == 0 || total == 0 { return .pending }
        if ratio <= 80 { return .pass }
        if ratio <= 100 { return .warn }
        return .fail
    }

    var body: some View {
        Form {
            Section("輸入") {
                LabeledNumberField(label: "靜載重 (DL)", value: $dead,  unit: "kgf/㎡")
                LabeledNumberField(label: "活載重 (LL)", value: $live,  unit: "kgf/㎡")
                LabeledNumberField(label: "容許承載", value: $allowable, unit: "kgf/㎡")
            }
            Section("檢核") {
                ResultRow(label: "總荷重 D+L", value: String(format: "%.0f kgf/㎡", total))
                ResultRow(label: "使用率",      value: String(format: "%.1f %%", ratio), status: status)
            }
            Section("依據") { Text("建築技術規則建築構造編 §17").font(.caption) }
            DisclaimerSection()
        }
    }
}
