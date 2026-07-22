import Foundation

struct ProfessionalTool: Identifiable, Hashable {
    let id: Int
    let title: String
    let group: String
    let focus: String
    let icon: String

    var checklist: [String] {
        [
            "確認「\(title)」的適用場所、對象、條件、法源與負責角色。",
            "逐項核對重點：\(focus)。",
            "完成必要量測、圖說、照片、證明或紀錄，標示版本與日期。",
            "記錄缺失、改善責任人、完成期限、複查結果與待追蹤事項。"
        ]
    }
}

enum ProfessionalToolCatalog {
    static let headerEyebrow = "PROFESSIONAL FIRE SAFETY TOOLBOX"
    static let headerTitle = "消防安全專業工具箱"
    static let headerSubtitle = "每個工具都有可勾選查核、風險分數速算、持久化案件筆記與分享紀錄。"
    static let searchPrompt = "搜尋設備、場所或檢修重點"
    static let storageKeyPrefix = "fire-code-tool.notes"
    static let disclaimer = Constants.calculatorDisclaimer

    private static let specs: [(String, String, [String])] = [
        ("場所判定", "building.2.fill", ["用途類組初判", "樓層高度條件", "樓地板面積門檻", "地下層場所檢核", "無開口樓層檢核", "高層建築條件", "複合用途場所檢核", "避難弱勢場所檢核", "危險物品場所檢核", "場所變更重新檢核"]),
        ("滅火設備", "drop.fill", ["滅火器配置檢核", "室內消防栓檢核", "室外消防栓檢核", "自動撒水設備檢核", "水霧設備檢核", "泡沫設備檢核", "二氧化碳設備檢核", "乾粉設備檢核", "簡易自動滅火設備", "廚房滅火設備檢核"]),
        ("警報設備", "bell.and.waves.left.and.right.fill", ["火警自動警報檢核", "手動報警設備檢核", "緊急廣播設備檢核", "瓦斯漏氣警報檢核", "一一九通報設備檢核", "探測器配置檢核", "受信總機檢核", "警報分區檢核", "標示燈設備檢核", "警報聯動測試"]),
        ("避難逃生", "figure.run", ["出口標示燈檢核", "避難方向指示檢核", "緊急照明設備檢核", "避難器具適用檢核", "緩降機設置檢核", "救助袋設置檢核", "避難動線淨空檢核", "安全梯防煙檢核", "緊急進口檢核", "避難層出口檢核"]),
        ("排煙防火", "wind", ["自然排煙條件檢核", "機械排煙設備檢核", "排煙口配置檢核", "排煙風管檢核", "防煙區劃檢核", "防火門聯動檢核", "防火捲門檢核", "貫穿部防火填塞", "防火區劃完整性", "排煙設備性能測試"]),
        ("消防水源", "water.waves", ["消防水池容量檢核", "有效水量計算檢核", "消防泵浦檢核", "備用泵浦檢核", "加壓送水裝置檢核", "屋頂水箱檢核", "採水口配置檢核", "送水口配置檢核", "消防管線耐壓測試", "緊急電源檢核"]),
        ("危險物品", "flame.fill", ["公共危險物品分類", "管制量倍數檢核", "儲存場所位置檢核", "防液堤容量檢核", "通風換氣設備檢核", "防爆電氣設備檢核", "靜電接地檢核", "禁火標示檢核", "洩漏應變物資檢核", "危險物品申報檢核"]),
        ("檢修申報", "checkmark.seal.fill", ["檢修申報期限檢核", "檢修設備範圍盤點", "外觀檢查紀錄", "性能檢查紀錄", "綜合檢查紀錄", "缺失改善追蹤", "消防專技簽證檢核", "檢修報告書檢核", "線上申報附件檢核", "申報後文件歸檔"]),
        ("施工驗收", "hammer.fill", ["消防圖說送審檢核", "設備材料送審檢核", "施工界面協調", "隱蔽工程查驗", "管線沖洗檢核", "設備試運轉檢核", "系統聯動測試", "竣工圖完整性", "消防竣工查驗檢核", "查驗缺失複查"]),
        ("緊急應變", "exclamationmark.shield.fill", ["自衛消防編組檢核", "滅火班任務檢核", "通報班任務檢核", "避難引導班檢核", "安全防護班檢核", "救護班任務檢核", "夜間人力配置檢核", "消防演練腳本檢核", "火災後復原檢核", "消防紀錄總歸檔"])
    ]

    static let groups = specs.map(\.0)

    static let tools: [ProfessionalTool] = specs.enumerated().flatMap { groupIndex, spec in
        spec.2.enumerated().map { itemIndex, title in
            ProfessionalTool(
                id: groupIndex * 10 + itemIndex + 1,
                title: title,
                group: spec.0,
                focus: "\(spec.0)情境的適用條件、現場狀態、文件完整性與期限風險",
                icon: spec.1
            )
        }
    }
}
