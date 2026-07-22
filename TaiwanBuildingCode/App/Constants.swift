//
//  Constants.swift
//  消防法規全圖解
//

import Foundation

enum Constants {
    // MARK: - IAP
    static let unlockProductID = "com.taiwanarch.firecode.fullunlock"
    static let fallbackPriceText = "NT$390"

    // MARK: - Free preview limits
    /// 圖解：第一版免費開放前 20 張，完整 250 張需進階解鎖。
    static let freeDesignIllustrationCount  = 20
    static let freeCalculatorCount          = 3
    static let freeBookmarkLimit            = 3
    /// 常用條文：第 0 個分類前 2 條免費；其他分類只開放第 1 條
    static let freeCommonClausesFirstGroup  = 2
    static let freeCommonClausesOtherGroups = 1

    // MARK: - Series mapping
    /// chapter id → series id
    /// threshold: Ch01, suppression equipment: Ch02–04, egress/rescue: Ch05–08
    static func seriesId(forChapter chapter: String) -> String {
        guard let n = Int(chapter) else { return "design" }
        if n == 1 { return "design" }
        if n <= 4 { return "struct" }
        return "equip"
    }

    static func seriesName(forSeriesId id: String) -> String {
        switch id {
        case "design": return "設置判定"
        case "struct": return "滅火設備"
        case "equip":  return "避難搶救"
        default:       return id
        }
    }

    // MARK: - Disclaimer
    static let calculatorDisclaimer =
        "⚠️ 本判定為速查輔助，正式設計、檢修與申報請依主管機關最新公告與消防專業人員判斷。"
}
