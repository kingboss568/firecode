//
//  RegulatoryResource.swift
//  消防法規全圖解
//
//  Curated official links for law lookup and fire safety work.
//

import Foundation

struct RegulatoryResource: Identifiable, Hashable {
    enum Category: String, CaseIterable, Identifiable {
        case law = "法規"
        case agency = "機關"
        case engineering = "工程"
        case system = "系統"

        var id: String { rawValue }
    }

    let id: String
    let title: String
    let subtitle: String
    let category: Category
    let url: URL
    let symbolName: String
    let keywords: [String]

    static let official: [RegulatoryResource] = [
        .init(
            id: "fire-equipment-standard-law-moj",
            title: "各類場所消防安全設備設置標準",
            subtitle: "全國法規資料庫：消防安全設備設置主法規",
            category: .law,
            url: URL(string: "https://law.moj.gov.tw/LawClass/LawAll.aspx?pcode=D0120029")!,
            symbolName: "flame.fill",
            keywords: ["消防安全設備", "設置標準", "消防栓", "撒水", "排煙", "D0120029"]
        ),
        .init(
            id: "fire-services-act-law-moj",
            title: "消防法",
            subtitle: "全國法規資料庫：消防管理基本法規",
            category: .law,
            url: URL(string: "https://law.moj.gov.tw/LawClass/LawAll.aspx?pcode=D0120001")!,
            symbolName: "scroll.fill",
            keywords: ["消防法", "消防安全", "檢修申報", "防火管理", "D0120001"]
        ),
        .init(
            id: "nfa-official",
            title: "內政部消防署",
            subtitle: "消防安全、災害搶救與防火宣導主管機關",
            category: .agency,
            url: URL(string: "https://www.nfa.gov.tw/")!,
            symbolName: "shield.lefthalf.filled",
            keywords: ["消防署", "內政部消防署", "消防安全", "防火管理"]
        ),
        .init(
            id: "taipei-fire",
            title: "臺北市政府消防局",
            subtitle: "地方消防法規、申辦服務與防火宣導",
            category: .agency,
            url: URL(string: "https://www.119.gov.taipei/")!,
            symbolName: "building.2.crop.circle.fill",
            keywords: ["臺北市消防局", "消防局", "申辦", "檢修申報"]
        ),
        .init(
            id: "new-taipei-fire",
            title: "新北市政府消防局",
            subtitle: "地方消防安全檢查與申辦服務",
            category: .agency,
            url: URL(string: "https://www.fire.ntpc.gov.tw/")!,
            symbolName: "checkmark.shield.fill",
            keywords: ["新北市消防局", "消防安全檢查", "申辦服務"]
        ),
        .init(
            id: "architecture-fire-research",
            title: "內政部建築研究所",
            subtitle: "建築防火避難、性能設計與研究資料",
            category: .engineering,
            url: URL(string: "https://www.abri.gov.tw/")!,
            symbolName: "books.vertical.fill",
            keywords: ["建築研究所", "防火避難", "防火性能", "研究"]
        ),
        .init(
            id: "law-search-system",
            title: "全國法規資料庫",
            subtitle: "消防法規、條文沿革與最新公告查詢",
            category: .system,
            url: URL(string: "https://law.moj.gov.tw/")!,
            symbolName: "network",
            keywords: ["全國法規資料庫", "法規查詢", "消防法規", "條文"]
        )
    ]

    static func filtered(query: String, category: Category?) -> [RegulatoryResource] {
        let normalized = query.trimmingCharacters(in: .whitespacesAndNewlines)
        return official.filter { resource in
            let categoryMatches = category == nil || resource.category == category
            guard !normalized.isEmpty else { return categoryMatches }
            let haystack = ([resource.title, resource.subtitle, resource.category.rawValue] + resource.keywords)
                .joined(separator: " ")
            return categoryMatches && haystack.localizedCaseInsensitiveContains(normalized)
        }
    }
}
