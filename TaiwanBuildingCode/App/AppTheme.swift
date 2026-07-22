//
//  AppTheme.swift
//  消防法規全圖解
//
//  Centralized colors & typography — 山形屋等角投影設計系統 v2
//

import SwiftUI

enum AppTheme {
    // ─── 主要品牌色 ───────────────────────────────────────────
    /// 深咖啡 / walnut  #3a2f1f
    static let primary       = Color(red: 0.227, green: 0.184, blue: 0.122)
    /// 典藏墨色 / ink
    static let ink           = Color(red: 0.086, green: 0.073, blue: 0.055)
    /// 線稿棕 / brown
    static let brown         = Color(red: 0.424, green: 0.250, blue: 0.082)
    /// 鐵鏽橘 / rust    #c66f3a  ← CTA / active 強調色
    static let rust          = Color(red: 0.776, green: 0.435, blue: 0.227)

    // ─── 紙本背景 ─────────────────────────────────────────────
    /// 米白紙 / paper   #fafaf6  ← App 主背景
    static let paper         = Color(red: 0.980, green: 0.980, blue: 0.965)
    /// 典藏法規版背景
    static let galleryBackground = LinearGradient(
        colors: [
            Color(red: 0.992, green: 0.984, blue: 0.960),
            Color(red: 0.973, green: 0.951, blue: 0.906)
        ],
        startPoint: .top,
        endPoint: .bottom
    )
    /// 米黃紙 / kraft   #e9e3d4  ← 卡片底色
    static let kraft         = Color(red: 0.914, green: 0.890, blue: 0.831)
    /// 紙本背景（深）   #f4ead4  ← Onboarding tabview 背景（延用）
    static let paperBG       = Color(red: 0.957, green: 0.918, blue: 0.831)

    // ─── 三大篇系列配色（等角圖面色） ─────────────────────────
    /// kraft-2 / 米黃淺  #cdb88a  設計篇
    static let designSeries  = Color(red: 0.804, green: 0.722, blue: 0.541)
    /// tile-2 / 中咖啡   #a08550  構造篇
    static let structSeries  = Color(red: 0.627, green: 0.522, blue: 0.314)
    /// 深咖啡           #8a6f3a  設備篇
    static let equipSeries   = Color(red: 0.541, green: 0.435, blue: 0.227)

    // ─── 等角圖面輔助色 ───────────────────────────────────────
    /// 窗戶天空藍 / sky  #a8c4d8
    static let sky           = Color(red: 0.659, green: 0.769, blue: 0.847)
    /// 暖黃金 / gold     #f0c674  燈泡 / 星號 / 齒輪
    static let gold          = Color(red: 0.941, green: 0.776, blue: 0.455)
    /// 靜音灰棕 / mute   #8a8377  次要文字
    static let mute          = Color(red: 0.541, green: 0.514, blue: 0.467)
    /// 分隔線 / line     #e6e1d4
    static let line          = Color(red: 0.902, green: 0.882, blue: 0.831)
    /// 葉綠 / leaf       #7d8f60
    static let leaf          = Color(red: 0.490, green: 0.561, blue: 0.376)
    /// 藍圖深藍 / blueprint #274060
    static let blueprint     = Color(red: 0.153, green: 0.251, blue: 0.376)
    /// 法規資源藍 / resource #2f6f8f
    static let resourceBlue  = Color(red: 0.184, green: 0.435, blue: 0.561)
    /// 資源頁淡底 / resource surface #edf4f3
    static let resourceSurface = Color(red: 0.929, green: 0.957, blue: 0.953)

    // ─── 計算結果三段式回饋 ────────────────────────────────────
    static let pass          = Color.green
    static let warn          = Color.orange
    static let fail          = Color.red

    // ─── 通用背景 ─────────────────────────────────────────────
    static let cardBG        = Color(.secondarySystemBackground)

    // ─── 已棄用相容名稱（保留以防其他舊檔引用） ──────────────
    static var accentBlue: Color { sky }
    static var accentGold: Color { gold }

    // ─── Series helper ─────────────────────────────────────────
    static func color(for seriesId: String) -> Color {
        switch seriesId {
        case "design":  return designSeries
        case "struct":  return structSeries
        case "equip":   return equipSeries
        default:        return primary
        }
    }
}
