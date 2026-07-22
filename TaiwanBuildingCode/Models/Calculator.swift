//
//  Calculator.swift
//  消防法規全圖解
//
//  Metadata describing the fire-code tool library.
//

import Foundation

enum CalcCategory: String, CaseIterable, Identifiable {
    case threshold  = "設置門檻"
    case water      = "水系滅火"
    case special    = "特殊滅火"
    case egress     = "警報避難"
    case inspection = "檢修管理"

    var id: String { rawValue }

    var symbolName: String {
        switch self {
        case .threshold:  return "building.2.crop.circle"
        case .water:      return "drop"
        case .special:    return "flame"
        case .egress:     return "figure.walk"
        case .inspection: return "checklist.checked"
        }
    }
}

struct CalculatorMeta: Identifiable, Hashable {
    let id: String
    let order: Int
    let title: String
    let subtitle: String
    let category: CalcCategory
    let articleRef: String
    let isFreePreview: Bool

    static let all: [CalculatorMeta] = [
        .init(id: "occupancy-threshold", order: 1, title: "用途設置門檻", subtitle: "用途、樓層、面積快速判斷", category: .threshold, articleRef: "各類場所消防安全設備設置標準", isFreePreview: true),
        .init(id: "floor-basement-risk", order: 2, title: "地下層風險", subtitle: "地下層、無開口樓層、避難層", category: .threshold, articleRef: "設置標準 通則", isFreePreview: true),
        .init(id: "area-split", order: 3, title: "樓地板面積拆分", subtitle: "同棟不同用途分區估算", category: .threshold, articleRef: "設置標準 通則", isFreePreview: true),
        .init(id: "fire-hydrant-required", order: 4, title: "室內消防栓判定", subtitle: "場所類別與樓層門檻", category: .threshold, articleRef: "室內消防栓設備", isFreePreview: true),
        .init(id: "sprinkler-required", order: 5, title: "撒水設備判定", subtitle: "高風險用途與面積門檻", category: .threshold, articleRef: "自動撒水設備", isFreePreview: true),
        .init(id: "alarm-required", order: 6, title: "火警警報判定", subtitle: "自動警報、緊急廣播、標示", category: .threshold, articleRef: "警報設備", isFreePreview: true),
        .init(id: "smoke-control-required", order: 7, title: "排煙設備判定", subtitle: "居室、走廊、地下空間", category: .threshold, articleRef: "排煙設備", isFreePreview: true),
        .init(id: "rescue-required", order: 8, title: "搶救設備判定", subtitle: "連結送水管、消防專用蓄水池", category: .threshold, articleRef: "消防搶救必要設備", isFreePreview: true),
        .init(id: "public-danger-check", order: 9, title: "危險物品場所", subtitle: "油類、化學品與特殊空間", category: .threshold, articleRef: "危險物品管理", isFreePreview: false),
        .init(id: "mixed-use-risk", order: 10, title: "複合用途檢核", subtitle: "商場、餐飲、辦公混合判斷", category: .threshold, articleRef: "複合用途場所", isFreePreview: false),
        .init(id: "height-highrise", order: 11, title: "高層建築檢核", subtitle: "樓層、高度、設備升級", category: .threshold, articleRef: "高層建築消防安全", isFreePreview: false),
        .init(id: "change-use-delta", order: 12, title: "變更使用差異", subtitle: "用途變更後新增設備清單", category: .threshold, articleRef: "變更使用消防檢討", isFreePreview: false),

        .init(id: "hydrant-radius", order: 13, title: "消防栓涵蓋半徑", subtitle: "水平距離與配置盲區", category: .water, articleRef: "室內消防栓設備", isFreePreview: false),
        .init(id: "hydrant-box-count", order: 14, title: "消防栓箱數量", subtitle: "樓層平面初估與轉角檢核", category: .water, articleRef: "室內消防栓設備", isFreePreview: false),
        .init(id: "hydrant-pump-flow", order: 15, title: "消防栓泵浦流量", subtitle: "同時放水口數與壓力", category: .water, articleRef: "室內消防栓設備", isFreePreview: false),
        .init(id: "hydrant-water-source", order: 16, title: "消防栓水源容量", subtitle: "有效水量與補水條件", category: .water, articleRef: "消防水源", isFreePreview: false),
        .init(id: "sprinkler-head-spacing", order: 17, title: "撒水頭間距", subtitle: "標準、密集與障礙檢核", category: .water, articleRef: "自動撒水設備", isFreePreview: false),
        .init(id: "sprinkler-clearance", order: 18, title: "撒水頭淨空", subtitle: "梁、天花、管線障礙", category: .water, articleRef: "撒水頭配置", isFreePreview: false),
        .init(id: "sprinkler-zone-area", order: 19, title: "撒水分區面積", subtitle: "流水檢知裝置與分區", category: .water, articleRef: "自動撒水設備", isFreePreview: false),
        .init(id: "sprinkler-water-source", order: 20, title: "撒水水源容量", subtitle: "放水時間、危險等級、有效水量", category: .water, articleRef: "消防水源", isFreePreview: false),
        .init(id: "deluge-zone", order: 21, title: "開放式撒水分區", subtitle: "劇場、舞台與高熱風險", category: .water, articleRef: "開放式撒水設備", isFreePreview: false),
        .init(id: "water-mist-coverage", order: 22, title: "水霧覆蓋檢核", subtitle: "油類危險區與設備間", category: .water, articleRef: "水霧滅火設備", isFreePreview: false),
        .init(id: "outdoor-hydrant", order: 23, title: "室外消防栓配置", subtitle: "基地周界與送水動線", category: .water, articleRef: "室外消防栓設備", isFreePreview: false),
        .init(id: "fire-department-connection", order: 24, title: "送水口檢核", subtitle: "位置、標示、車道接近性", category: .water, articleRef: "送水口與連結送水管", isFreePreview: false),

        .init(id: "foam-required", order: 25, title: "泡沫設備判定", subtitle: "油類、停車、危險區域", category: .special, articleRef: "泡沫滅火設備", isFreePreview: false),
        .init(id: "foam-agent-capacity", order: 26, title: "泡沫原液容量", subtitle: "放射時間與混合比例", category: .special, articleRef: "泡沫滅火設備", isFreePreview: false),
        .init(id: "co2-required", order: 27, title: "二氧化碳判定", subtitle: "機房、油槽、局部/全區放射", category: .special, articleRef: "二氧化碳滅火設備", isFreePreview: false),
        .init(id: "co2-room-volume", order: 28, title: "CO2 防護區體積", subtitle: "體積、開口、濃度保留", category: .special, articleRef: "二氧化碳滅火設備", isFreePreview: false),
        .init(id: "dry-chemical-required", order: 29, title: "乾粉設備判定", subtitle: "特殊危險物與局部放射", category: .special, articleRef: "乾粉滅火設備", isFreePreview: false),
        .init(id: "clean-agent-room", order: 30, title: "潔淨氣體機房", subtitle: "資料機房與精密設備保護", category: .special, articleRef: "特殊滅火設備", isFreePreview: false),
        .init(id: "kitchen-hood-risk", order: 31, title: "廚房排油煙區", subtitle: "排油煙罩、風管與爐具", category: .special, articleRef: "廚房滅火設備", isFreePreview: false),
        .init(id: "generator-room-risk", order: 32, title: "發電機室風險", subtitle: "燃油、通風與滅火方式", category: .special, articleRef: "機房消防安全", isFreePreview: false),
        .init(id: "transformer-room-risk", order: 33, title: "變電設備風險", subtitle: "油浸式、乾式、空間分隔", category: .special, articleRef: "電氣設備場所", isFreePreview: false),
        .init(id: "chemical-storage-risk", order: 34, title: "化學品儲放檢核", subtitle: "危害分類、相容性、滅火方式", category: .special, articleRef: "危險物品場所", isFreePreview: false),
        .init(id: "mechanical-parking-risk", order: 35, title: "機械停車消防", subtitle: "升降式、橫移式、排煙與泡沫", category: .special, articleRef: "停車空間消防安全", isFreePreview: false),
        .init(id: "warehouse-storage-risk", order: 36, title: "倉儲堆高風險", subtitle: "堆高、貨架、撒水障礙", category: .special, articleRef: "倉儲場所消防安全", isFreePreview: false),

        .init(id: "alarm-zone", order: 37, title: "火警分區", subtitle: "樓層、面積與受信總機分區", category: .egress, articleRef: "火警自動警報設備", isFreePreview: false),
        .init(id: "detector-type", order: 38, title: "探測器選型", subtitle: "偵煙、偵熱、火焰與環境限制", category: .egress, articleRef: "探測器設置", isFreePreview: false),
        .init(id: "broadcast-zone", order: 39, title: "緊急廣播分區", subtitle: "樓層、避難動線與音量", category: .egress, articleRef: "緊急廣播設備", isFreePreview: false),
        .init(id: "exit-light-spacing", order: 40, title: "出口標示配置", subtitle: "視認距離、轉角與方向燈", category: .egress, articleRef: "標示設備", isFreePreview: false),
        .init(id: "emergency-lighting", order: 41, title: "緊急照明檢核", subtitle: "避難通路、樓梯間、停電照度", category: .egress, articleRef: "緊急照明設備", isFreePreview: false),
        .init(id: "evac-route-width", order: 42, title: "避難動線寬度", subtitle: "走廊、樓梯、出口瓶頸", category: .egress, articleRef: "避難設施", isFreePreview: false),
        .init(id: "smoke-exhaust-area", order: 43, title: "排煙區劃面積", subtitle: "自然/機械排煙初估", category: .egress, articleRef: "排煙設備", isFreePreview: false),
        .init(id: "smoke-duct-route", order: 44, title: "排煙風管動線", subtitle: "防火區劃穿越與風管標示", category: .egress, articleRef: "排煙設備", isFreePreview: false),
        .init(id: "fire-elevator", order: 45, title: "消防電梯檢核", subtitle: "前室、電源、緊急操作", category: .egress, articleRef: "消防電梯", isFreePreview: false),
        .init(id: "rescue-opening", order: 46, title: "救助進入口", subtitle: "尺寸、位置、標示與外部接近", category: .egress, articleRef: "救助進入口", isFreePreview: false),
        .init(id: "fire-lane", order: 47, title: "消防車道檢核", subtitle: "寬度、轉彎、救災活動空間", category: .egress, articleRef: "消防車輛救災動線", isFreePreview: false),
        .init(id: "power-emergency", order: 48, title: "緊急電源檢核", subtitle: "消防泵、排煙、警報供電", category: .egress, articleRef: "緊急電源", isFreePreview: false),

        .init(id: "inspection-cycle", order: 49, title: "檢修申報週期", subtitle: "場所類別與申報頻率", category: .inspection, articleRef: "消防安全設備檢修申報", isFreePreview: false),
        .init(id: "inspection-form", order: 50, title: "檢修表單準備", subtitle: "設備清冊與圖說附件", category: .inspection, articleRef: "檢修申報作業", isFreePreview: false),
        .init(id: "defect-priority", order: 51, title: "缺失優先級", subtitle: "立即改善、限期改善、追蹤", category: .inspection, articleRef: "檢修缺失管理", isFreePreview: false),
        .init(id: "photo-evidence", order: 52, title: "照片佐證清單", subtitle: "送水口、泵浦、受信總機、標示", category: .inspection, articleRef: "檢修佐證資料", isFreePreview: false),
        .init(id: "maintenance-log", order: 53, title: "保養紀錄檢核", subtitle: "泵浦試運轉與警報測試", category: .inspection, articleRef: "消防設備維護", isFreePreview: false),
        .init(id: "training-drill", order: 54, title: "演練資料檢核", subtitle: "避難演練、教育訓練、紀錄", category: .inspection, articleRef: "防火管理", isFreePreview: false),
        .init(id: "authority-links", order: 55, title: "官方法規連結", subtitle: "全國法規、消防署、地方消防局", category: .inspection, articleRef: "官方資源", isFreePreview: false),
        .init(id: "review-note", order: 56, title: "審查備註整理", subtitle: "設計、送審、變更說明", category: .inspection, articleRef: "消防審查作業", isFreePreview: false),
        .init(id: "contractor-check", order: 57, title: "廠商交付檢核", subtitle: "竣工圖、型錄、測試報告", category: .inspection, articleRef: "竣工查驗", isFreePreview: false),
        .init(id: "site-walkthrough", order: 58, title: "現場巡檢路線", subtitle: "從受信總機到末端設備", category: .inspection, articleRef: "現場檢查", isFreePreview: false),
        .init(id: "code-change-watch", order: 59, title: "法規更新追蹤", subtitle: "最新公告與版本比對", category: .inspection, articleRef: "主管機關公告", isFreePreview: false),
        .init(id: "pro-report-outline", order: 60, title: "Pro 報告大綱", subtitle: "檢核結論、缺失、改善建議", category: .inspection, articleRef: "專業報告整理", isFreePreview: false),
    ]

    static var byCategory: [CalcCategory: [CalculatorMeta]] {
        Dictionary(grouping: all, by: \.category)
    }

    static var freePreviewIDs: Set<String> {
        Set(all.filter(\.isFreePreview).map(\.id))
    }
}
