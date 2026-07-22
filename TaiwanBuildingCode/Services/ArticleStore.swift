//
//  ArticleStore.swift
//  消防法規全圖解
//
//  Loads articles.json from the app bundle and exposes derived collections.
//

import Foundation
import Combine

@MainActor
final class ArticleStore: ObservableObject {

    @Published private(set) var bundle: ArticleBundle?
    @Published private(set) var loadError: String?

    init(autoload: Bool = true) {
        if autoload { load() }
    }

    func load() {
        // 必須在背景執行緒讀取，避免主執行緒 blocking I/O 觸發 watchdog (SIGKILL)
        Task {
            guard let url = Bundle.main.url(forResource: "articles", withExtension: "json") else {
                self.loadError = "articles.json not found in bundle"
                return
            }
            do {
                let decoded = try await Task.detached(priority: .userInitiated) {
                    let raw = try Data(contentsOf: url)
                    return try JSONDecoder().decode(ArticleBundle.self, from: raw)
                }.value
                self.bundle = decoded
                self.loadError = nil
            } catch {
                self.loadError = error.localizedDescription
            }
        }
    }

    // MARK: - Derived collections

    var allArticles: [Article] { bundle?.articles ?? [] }
    var allChapters: [Chapter] { bundle?.chapters ?? [] }

    func articles(inChapter id: String) -> [Article] {
        allArticles.filter { $0.chapter == id }.sorted { $0.serial < $1.serial }
    }

    func articles(inSeries seriesId: String) -> [Article] {
        allArticles.filter { $0.seriesId == seriesId }
    }

    func chapters(inSeries seriesId: String) -> [Chapter] {
        allChapters.filter { $0.seriesId == seriesId }
    }

    func article(by id: String) -> Article? {
        allArticles.first { $0.id == id }
    }

    func chapter(by id: String) -> Chapter? {
        allChapters.first { $0.id == id }
    }

    // MARK: - Search

    /// Simple linear search across title_zh / title_en / summary / key_visual / article_no.
    /// 250 entries is small enough for a linear scan.
    func search(_ q: String) -> [Article] {
        let needle = q.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
        guard !needle.isEmpty else { return [] }
        return allArticles.filter { a in
            a.title_zh.lowercased().contains(needle) ||
            a.title_en.lowercased().contains(needle) ||
            a.summary.lowercased().contains(needle) ||
            a.key_visual.lowercased().contains(needle) ||
            a.article_no.lowercased().contains(needle) ||
            a.id.contains(needle)
        }
    }

    // MARK: - Preview

    static var preview: ArticleStore {
        let s = ArticleStore(autoload: false)
        // Inject a tiny sample so SwiftUI Previews don't crash without the bundle.
        let sampleSeries = SeriesMeta(
            title_zh: "消防法規全圖解",
            title_en: "Taiwan Fire Safety Regulations: Illustrated Guide",
            subtitle_zh: "視覺化解讀台灣消防安全設備法規",
            version: "1.0", language: "zh-TW",
            source: "各類場所消防安全設備設置標準／消防法",
            publisher: "中華民國 內政部",
            total_articles: 1, chapters: 1
        )
        let sampleChapter = Chapter(id: "01",
                                    title_zh: "設置判定",
                                    title_en: "Installation Thresholds",
                                    intro: "依場所、樓層與樓地板面積判斷消防安全設備。")
        let sampleArticle = Article(id: "01-01", chapter: "01",
                                    article_no: "設置標準 第15條、第34條",
                                    title_zh: "室內消防栓設備",
                                    title_en: "Indoor Fire Hydrant",
                                    key_visual: "水平距離 25 公尺與消防栓箱配置",
                                    summary: "依樓層、用途及樓地板面積判斷室內消防栓設備設置需求。",
                                    filename: "01-01-室內消防栓設備")
        s.bundle = ArticleBundle(series: sampleSeries,
                                 chapters: [sampleChapter],
                                 articles: [sampleArticle])
        return s
    }
}
