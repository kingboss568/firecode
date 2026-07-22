//
//  EquipCalculators.swift
//  設備篇 8 個計算器（watercap, plumbing, ventilate, elevator, hvac, rain, windowarea, parktower）
//

import SwiftUI

// MARK: - 23. 給水容量

struct WaterCapacityCalculatorView: View {
    enum Use: String, CaseIterable, Identifiable {
        case residential = "住宅 (人/日)"
        case office      = "辦公 (人/日)"
        case retail      = "零售 (人/日)"
        case school      = "學校 (學生/日)"
        case medical     = "醫院 (病床/日)"
        var id: String { rawValue }

        // 每人每日用水量（公升）
        var perPersonLpd: Double {
            switch self {
            case .residential: return 250
            case .office:      return 100
            case .retail:      return 60
            case .school:      return 50
            case .medical:     return 600
            }
        }
    }

    @State private var use: Use = .residential
    @State private var people: String = ""
    @State private var safetyFactor: String = "1.5"

    private var n: Double { Double(people) ?? 0 }
    private var s: Double { Double(safetyFactor) ?? 1 }
    private var dailyDemand: Double { n * use.perPersonLpd }
    private var tankCapacity: Double { dailyDemand * s / 1000 }   // m³ = ton

    var body: some View {
        Form {
            Section("用途與人口") {
                Picker("用途", selection: $use) {
                    ForEach(Use.allCases) { Text($0.rawValue).tag($0) }
                }
                LabeledNumberField(label: "使用人數", value: $people, unit: "人")
                LabeledNumberField(label: "安全係數", value: $safetyFactor, unit: "")
            }
            Section("計算結果") {
                ResultRow(label: "日用水量", value: String(format: "%.0f L/日", dailyDemand))
                ResultRow(label: "建議水池容量", value: String(format: "%.1f 公噸 (m³)", tankCapacity),
                          status: .pass)
            }
            Section("依據") { Text("建築技術規則建築設備編 §27").font(.caption) }
            DisclaimerSection()
        }
    }
}

// MARK: - 24. 衛生器具最低數

struct PlumbingFixtureCalculatorView: View {
    enum Use: String, CaseIterable, Identifiable {
        case office = "辦公"
        case school = "學校"
        case retail = "零售/商場"
        case theater = "戲院"
        var id: String { rawValue }

        // (男廁每 X 人 1 大便器, 男廁每 X 人 1 小便器, 女廁每 X 人 1 大便器, 每 X 人 1 洗面盆)
        var ratios: (Double, Double, Double, Double) {
            switch self {
            case .office:  return (50, 30, 25, 50)
            case .school:  return (50, 25, 25, 60)
            case .retail:  return (75, 50, 50, 75)
            case .theater: return (60, 40, 30, 60)
            }
        }
    }

    @State private var use: Use = .office
    @State private var menCount: String = ""
    @State private var womenCount: String = ""

    private var m: Double { Double(menCount) ?? 0 }
    private var w: Double { Double(womenCount) ?? 0 }

    var body: some View {
        Form {
            Section("用途與人口") {
                Picker("用途", selection: $use) {
                    ForEach(Use.allCases) { Text($0.rawValue).tag($0) }
                }
                LabeledNumberField(label: "男性人數", value: $menCount,   unit: "人")
                LabeledNumberField(label: "女性人數", value: $womenCount, unit: "人")
            }
            Section("應設衛生器具最低數") {
                let r = use.ratios
                ResultRow(label: "男大便器", value: "\(Int(ceil(m / r.0))) 個", status: .pass)
                ResultRow(label: "男小便器", value: "\(Int(ceil(m / r.1))) 個", status: .pass)
                ResultRow(label: "女大便器", value: "\(Int(ceil(w / r.2))) 個", status: .pass)
                ResultRow(label: "洗面盆",   value: "\(Int(ceil((m + w) / r.3))) 個", status: .pass)
            }
            Section("依據") { Text("建築技術規則建築設備編 §37").font(.caption) }
            DisclaimerSection()
        }
    }
}

// MARK: - 25. 通風換氣量

struct VentilationCalculatorView: View {
    enum Space: String, CaseIterable, Identifiable {
        case office     = "辦公室"
        case classroom  = "教室"
        case kitchen    = "廚房"
        case parking    = "地下停車"
        case bathroom   = "浴廁"
        var id: String { rawValue }

        var ach: Double {
            switch self {
            case .office:    return 6
            case .classroom: return 8
            case .kitchen:   return 30
            case .parking:   return 10
            case .bathroom:  return 15
            }
        }
    }

    @State private var space: Space = .office
    @State private var area: String = ""
    @State private var height: String = "3.0"

    private var a: Double { Double(area) ?? 0 }
    private var h: Double { Double(height) ?? 0 }
    private var volume: Double { a * h }
    private var hourlyVent: Double { volume * space.ach }   // m³/h
    private var minuteVent: Double { hourlyVent / 60 }       // m³/min

    var body: some View {
        Form {
            Section("空間類型") {
                Picker("用途", selection: $space) {
                    ForEach(Space.allCases) { Text($0.rawValue).tag($0) }
                }
            }
            Section("輸入") {
                LabeledNumberField(label: "樓地板面積", value: $area, unit: "㎡")
                LabeledNumberField(label: "天花板高",   value: $height, unit: "m")
            }
            Section("計算結果") {
                ResultRow(label: "室容積", value: String(format: "%.1f m³", volume))
                ResultRow(label: "ACH 每小時換氣次數", value: "\(Int(space.ach))")
                ResultRow(label: "每小時換氣量", value: String(format: "%.0f m³/h", hourlyVent), status: .pass)
                ResultRow(label: "每分鐘換氣量", value: String(format: "%.1f m³/min", minuteVent))
            }
            Section("依據") { Text("建築技術規則建築設備編 §102").font(.caption) }
            DisclaimerSection()
        }
    }
}

// MARK: - 26. 電梯需量

struct ElevatorCalculatorView: View {
    @State private var floors: String = "10"
    @State private var population: String = ""    // 服務人口
    @State private var carCapacity: String = "13" // 載重人數
    @State private var rttSeconds: String = "120" // 一趟往返秒數

    private var f: Double { Double(floors) ?? 0 }
    private var p: Double { Double(population) ?? 0 }
    private var c: Double { Double(carCapacity) ?? 1 }
    private var rtt: Double { Double(rttSeconds) ?? 1 }
    /// 5min 載運人數 = 300 / RTT × 載重
    private var per5min: Double { 300 / rtt * c }
    /// 載運率 = per5min / 服務人口
    private var ratio: Double { p > 0 ? per5min / p * 100 : 0 }
    /// 建議部數（一般辦公 ≥ 12% 載運率）
    private var elevatorCount: Int {
        guard p > 0, ratio > 0 else { return 0 }
        let target = 12.0
        return max(1, Int(ceil(target / ratio)))
    }

    var body: some View {
        Form {
            Section("輸入") {
                LabeledNumberField(label: "層數", value: $floors, unit: "層")
                LabeledNumberField(label: "服務人口", value: $population, unit: "人")
                LabeledNumberField(label: "車廂載重", value: $carCapacity, unit: "人")
                LabeledNumberField(label: "一趟往返", value: $rttSeconds, unit: "s")
            }
            Section("計算結果") {
                ResultRow(label: "5分鐘載運人數",   value: String(format: "%.0f 人", per5min))
                ResultRow(label: "載運率",          value: String(format: "%.1f %%", ratio))
                ResultRow(label: "建議電梯部數",     value: "\(elevatorCount) 部", status: .pass)
            }
            Section("依據") {
                Text("建築技術規則建築設備編 §111")
                    .font(.caption)
                Text("一般辦公建議 ≥ 12% 載運率；豪宅住宅 ≥ 15%")
                    .font(.caption2).foregroundStyle(.secondary)
            }
            DisclaimerSection()
        }
    }
}

// MARK: - 27. 空調容量

struct HVACCalculatorView: View {
    enum Use: String, CaseIterable, Identifiable {
        case office     = "辦公室"
        case retail     = "商場"
        case restaurant = "餐廳"
        case classroom  = "教室"
        case server     = "機房"
        var id: String { rawValue }

        // W/㎡
        var loadWatt: Double {
            switch self {
            case .office:     return 150
            case .retail:     return 200
            case .restaurant: return 300
            case .classroom:  return 180
            case .server:     return 800
            }
        }
    }

    @State private var use: Use = .office
    @State private var area: String = ""

    private var a: Double { Double(area) ?? 0 }
    private var totalKW: Double { a * use.loadWatt / 1000 }
    private var totalRT: Double { totalKW / 3.517 }   // 1 RT = 3.517 kW

    var body: some View {
        Form {
            Section("用途") {
                Picker("用途", selection: $use) {
                    ForEach(Use.allCases) { Text($0.rawValue).tag($0) }
                }
            }
            Section("輸入") {
                LabeledNumberField(label: "樓地板面積", value: $area, unit: "㎡")
            }
            Section("計算結果") {
                ResultRow(label: "估算冷負荷", value: "\(Int(use.loadWatt)) W/㎡")
                ResultRow(label: "總冷負荷",   value: String(format: "%.1f kW", totalKW), status: .pass)
                ResultRow(label: "= 換算冷凍噸", value: String(format: "%.1f RT", totalRT), status: .pass)
            }
            Section("依據") {
                Text("建築技術規則建築設備編 §125")
                    .font(.caption)
                Text("此為粗估值，實際應依氣候區、玻璃比例、人員密度詳算")
                    .font(.caption2).foregroundStyle(.secondary)
            }
            DisclaimerSection()
        }
    }
}

// MARK: - 28. 雨水回收量

struct RainwaterCalculatorView: View {
    @State private var roofArea: String = ""
    @State private var annualRain: String = "2500" // mm（台北年雨量）
    @State private var runoffCoef: String = "0.85"

    private var a: Double { Double(roofArea) ?? 0 }
    private var r: Double { Double(annualRain) ?? 0 }
    private var c: Double { Double(runoffCoef) ?? 0 }
    private var annual: Double { a * (r / 1000) * c }   // m³/年
    private var monthly: Double { annual / 12 }
    private var daily: Double { annual / 365 }

    var body: some View {
        Form {
            Section("輸入") {
                LabeledNumberField(label: "屋頂集水面積", value: $roofArea, unit: "㎡")
                LabeledNumberField(label: "年雨量", value: $annualRain, unit: "mm")
                LabeledNumberField(label: "入流係數", value: $runoffCoef, unit: "")
            }
            Section("計算結果") {
                ResultRow(label: "年回收量",   value: String(format: "%.1f m³", annual), status: .pass)
                ResultRow(label: "月平均量",   value: String(format: "%.1f m³", monthly))
                ResultRow(label: "日平均量",   value: String(format: "%.2f m³", daily))
            }
            Section("常見年雨量") {
                Text("台北 2500 / 桃竹苗 1800 / 中部 1500 / 高屏 2200 / 宜蘭 4000")
                    .font(.caption2).foregroundStyle(.secondary)
            }
            Section("依據") { Text("綠建築 EEWH 標章 / 內政部建築節能設計規範").font(.caption) }
            DisclaimerSection()
        }
    }
}

// MARK: - 29. 開窗率/採光面積

struct WindowAreaCalculatorView: View {
    @State private var roomArea: String = ""
    @State private var windowArea: String = ""

    private var r: Double { Double(roomArea) ?? 0 }
    private var w: Double { Double(windowArea) ?? 0 }
    /// 法規：採光開口 ≥ 居室樓地板 1/8
    private var ratio: Double { r > 0 ? w / r * 100 : 0 }
    private var minRequired: Double { r / 8 }
    private var status: ResultStatus {
        guard r > 0, w > 0 else { return .pending }
        return ratio >= 12.5 ? .pass : .fail
    }

    var body: some View {
        Form {
            Section("輸入") {
                LabeledNumberField(label: "居室樓地板", value: $roomArea, unit: "㎡")
                LabeledNumberField(label: "採光開口", value: $windowArea, unit: "㎡")
            }
            Section("檢核") {
                ResultRow(label: "開窗率", value: String(format: "%.1f %%", ratio), status: status)
                ResultRow(label: "至少需要 1/8 = ",
                          value: String(format: "%.2f ㎡", minRequired))
                ResultRow(label: "差額", value: String(format: "%.2f ㎡", w - minRequired),
                          status: w >= minRequired ? .pass : .fail)
            }
            Section("依據") { Text("建築技術規則建築設計施工編 §40").font(.caption) }
            DisclaimerSection()
        }
    }
}

// MARK: - 30. 機械停車塔規格

struct ParkTowerCalculatorView: View {
    enum CarType: String, CaseIterable, Identifiable {
        case basic   = "基本車格 (轎車)"
        case large   = "大型車 (休旅)"
        case truck   = "輕卡車"
        var id: String { rawValue }

        // (寬 cm, 長 cm, 高 cm, 載重 kg)
        var dims: (Double, Double, Double, Double) {
            switch self {
            case .basic: return (190, 500, 155, 2000)
            case .large: return (220, 530, 175, 2500)
            case .truck: return (250, 700, 250, 3500)
            }
        }
    }

    @State private var carType: CarType = .basic
    @State private var ramp: String = ""  // 出入坡道坡度 %

    private var p: Double { Double(ramp) ?? 0 }

    var body: some View {
        Form {
            Section("車格類型") {
                Picker("類型", selection: $carType) {
                    ForEach(CarType.allCases) { Text($0.rawValue).tag($0) }
                }
            }
            Section("車格規格") {
                let d = carType.dims
                ResultRow(label: "寬", value: "\(Int(d.0)) cm", status: .pass)
                ResultRow(label: "長", value: "\(Int(d.1)) cm", status: .pass)
                ResultRow(label: "高", value: "\(Int(d.2)) cm", status: .pass)
                ResultRow(label: "載重", value: "\(Int(d.3)) kg", status: .pass)
            }
            Section("出入坡道檢核") {
                LabeledNumberField(label: "坡度", value: $ramp, unit: "%")
                ResultRow(label: "≤ 17 %（直線坡道）",
                          value: String(format: "%.1f %%", p),
                          status: p > 0 ? (p <= 17 ? .pass : .fail) : .pending)
            }
            Section("依據") { Text("建築技術規則建築設計施工編 §61").font(.caption) }
            DisclaimerSection()
        }
    }
}
