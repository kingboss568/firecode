//
//  IllustrationsHomeView.swift
//  Tab 1 root — 消防法規圖解分類
//  三大類大卡片 → 章節 → 縮圖網格 → 圖解詳情
//

import SwiftUI

// MARK: - Home

struct IllustrationsHomeView: View {
    @EnvironmentObject var store: ArticleStore
    @EnvironmentObject var iap: IAPManager

    private let categories: [HomeCategory] = [
        .init(id: "threshold", title: "設置判定", subtitle: "用途門檻", range: "Ch 01", chapterIDs: ["01"], icon: .flame, color: AppTheme.rust),
        .init(id: "suppression", title: "滅火設備", subtitle: "水系與特殊", range: "Ch 02-04", chapterIDs: ["02", "03", "04"], icon: .lightbulb, color: AppTheme.blueprint),
        .init(id: "alarm", title: "警報通報", subtitle: "探測與廣播", range: "Ch 05", chapterIDs: ["05"], icon: .gear, color: AppTheme.gold),
        .init(id: "egress", title: "避難逃生", subtitle: "標示與照明", range: "Ch 06", chapterIDs: ["06"], icon: .stairSmall, color: AppTheme.sky),
        .init(id: "rescue", title: "搶救檢修", subtitle: "救災與申報", range: "Ch 07-08", chapterIDs: ["07", "08"], icon: .boxBand, color: AppTheme.leaf),
    ]

    private var featuredArticles: [Article] {
        let preferred = ["01-01", "03-01", "05-01", "06-01", "07-01"]
        let picked = preferred.compactMap { store.article(by: $0) }
        if picked.count >= 4 { return picked }
        return Array(store.allArticles.prefix(5))
    }

    var body: some View {
        NavigationStack {
            ZStack {
                AppTheme.galleryBackground.ignoresSafeArea()
                ScrollView {
                    VStack(alignment: .leading, spacing: 12) {
                        titleBlock
                            .padding(.top, 14)

                        heroBanner

                        NavigationLink { SearchView() } label: {
                            SearchBarMockup()
                        }
                        .buttonStyle(.plain)

                        denseStatsStrip

                        sectionHeader("五大分類", trailing: "250 張完整索引") {
                            CategoryChapterListView(title: "全部圖解", chapterIDs: store.allChapters.map(\.id))
                        }
                        LazyVGrid(columns: [GridItem(.flexible(), spacing: 10), GridItem(.flexible(), spacing: 10)], spacing: 10) {
                            ForEach(categories) { item in
                                let count = articleCount(for: item.chapterIDs)
                                NavigationLink {
                                    CategoryChapterListView(title: item.title, chapterIDs: item.chapterIDs)
                                } label: {
                                    CategoryTile(category: item, count: count)
                                }
                                .buttonStyle(.plain)
                            }
                        }

                        focusCards

                        sectionHeader("精選圖解", trailing: "全部") {
                            CategoryChapterListView(title: "全部圖解", chapterIDs: store.allChapters.map(\.id))
                        }
                        featuredStrip

                        Spacer().frame(height: 104)
                    }
                    .padding(.horizontal, 18)
                }
            }
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    NavigationLink { SearchView() } label: {
                        Image(systemName: "magnifyingglass")
                            .foregroundStyle(AppTheme.primary)
                    }
                }
            }
            .navigationBarTitleDisplayMode(.inline)
        }
    }

    private func articleCount(for chapterIDs: [String]) -> Int {
        store.allArticles.filter { chapterIDs.contains($0.chapter) }.count
    }

    private var titleBlock: some View {
        HStack(alignment: .firstTextBaseline) {
            VStack(alignment: .leading, spacing: 4) {
                Text("典藏法規版")
                    .font(.system(size: 12, weight: .semibold))
                    .foregroundStyle(AppTheme.rust)
                Text("消防法規全圖解")
                    .font(.system(size: 30, weight: .heavy, design: .serif))
                    .foregroundStyle(AppTheme.ink)
                    .minimumScaleFactor(0.82)
            }
            Spacer()
            if !iap.isUnlocked {
                NavigationLink { PaywallView() } label: {
                    Image(systemName: "lock.badge.clock")
                        .font(.system(size: 24, weight: .semibold))
                        .foregroundStyle(AppTheme.ink)
                        .frame(width: 42, height: 42)
                        .background(.white.opacity(0.82), in: RoundedRectangle(cornerRadius: 12))
                        .overlay(RoundedRectangle(cornerRadius: 12).stroke(AppTheme.line, lineWidth: 1))
                }
            }
        }
    }

    private var heroBanner: some View {
        Image("FireCodeHero")
            .resizable()
            .scaledToFill()
            .frame(height: 116)
            .frame(maxWidth: .infinity)
            .clipShape(RoundedRectangle(cornerRadius: 18))
            .shadow(color: AppTheme.primary.opacity(0.16), radius: 14, x: 0, y: 8)
    }

    private var denseStatsStrip: some View {
        HStack(spacing: 0) {
            StatColumn(value: "250", label: "圖解")
            Divider().frame(height: 32).overlay(AppTheme.line)
            StatColumn(value: "20", label: "免費預覽")
            Divider().frame(height: 32).overlay(AppTheme.line)
            StatColumn(value: "100", label: "專業工具")
            Divider().frame(height: 32).overlay(AppTheme.line)
            StatColumn(value: "5", label: "大分類")
        }
        .padding(.vertical, 10)
        .background(.white.opacity(0.88), in: RoundedRectangle(cornerRadius: 16))
        .overlay(RoundedRectangle(cornerRadius: 16).stroke(AppTheme.line, lineWidth: 1))
    }

    private func sectionHeader<Destination: View>(_ title: String, trailing: String?, destination: @escaping () -> Destination) -> some View {
        HStack(alignment: .firstTextBaseline) {
            Text(title)
                .font(.system(size: 20, weight: .heavy))
                .foregroundStyle(AppTheme.ink)
            Spacer()
            if let trailing {
                NavigationLink(destination: destination()) {
                    Text(trailing)
                        .font(.system(size: 13, weight: .bold))
                        .foregroundStyle(AppTheme.rust)
                }
            }
        }
    }

    private var focusCards: some View {
        VStack(spacing: 10) {
            NavigationLink { PaywallView() } label: {
                FocusCard(title: iap.isUnlocked ? "Pro 已解鎖" : "Pro / 解鎖完整圖解",
                          subtitle: "250 張圖解・全部工具・無廣告",
                          icon: "crown.fill",
                          color: AppTheme.rust)
            }
            .buttonStyle(.plain)

            HStack(spacing: 10) {
                NavigationLink { ProfessionalToolsHomeView() } label: {
                    FocusCard(title: "消防工具庫", subtitle: "100 個互動工具", icon: "wrench.and.screwdriver.fill", color: AppTheme.blueprint, compact: true)
                }
                NavigationLink { RegulatoryResourcesView() } label: {
                    FocusCard(title: "官方資源", subtitle: "法規與網站入口", icon: "link", color: AppTheme.resourceBlue, compact: true)
                }
            }
            .buttonStyle(.plain)
        }
    }

    private var featuredStrip: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 14) {
                ForEach(featuredArticles) { article in
                    NavigationLink {
                        if iap.canAccess(article: article, allArticles: store.allArticles) {
                            ArticleDetailView(article: article)
                        } else {
                            PaywallView()
                        }
                    } label: {
                        FeaturedArticleCard(article: article,
                                            locked: !iap.canAccess(article: article, allArticles: store.allArticles))
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding(.vertical, 2)
        }
        .scrollClipDisabled()
    }

}

private struct HomeCategory: Identifiable {
    let id: String
    let title: String
    let subtitle: String
    let range: String
    let chapterIDs: [String]
    let icon: IsoIconKind
    let color: Color
}

private struct StatColumn: View {
    let value: String
    let label: String

    var body: some View {
        VStack(spacing: 2) {
            Text(value)
                .font(.system(size: 20, weight: .heavy, design: .serif))
                .foregroundStyle(AppTheme.rust)
            Text(label)
                .font(.system(size: 11, weight: .bold))
                .foregroundStyle(AppTheme.mute)
                .lineLimit(1)
        }
        .frame(maxWidth: .infinity)
    }
}

private struct SearchBarMockup: View {
    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: "magnifyingglass")
                .font(.system(size: 22, weight: .medium))
                .foregroundStyle(AppTheme.brown)
            Text("搜尋條文、設備、撒水、排煙、避難...")
                .font(.system(size: 16, weight: .medium))
                .foregroundStyle(AppTheme.mute)
                .lineLimit(1)
            Spacer()
            Image(systemName: "slider.horizontal.3")
                .font(.system(size: 22, weight: .semibold))
                .foregroundStyle(AppTheme.brown)
        }
        .padding(.horizontal, 16)
        .frame(height: 54)
        .background(.white.opacity(0.9), in: RoundedRectangle(cornerRadius: 16))
        .overlay(RoundedRectangle(cornerRadius: 16).stroke(AppTheme.line, lineWidth: 1))
    }
}

private struct CategoryTile: View {
    let category: HomeCategory
    let count: Int

    var body: some View {
        HStack(spacing: 10) {
            RoundedRectangle(cornerRadius: 2)
                .fill(category.color)
                .frame(width: 4)
                .padding(.vertical, -4)
            VStack(alignment: .leading, spacing: 4) {
                HStack(alignment: .top) {
                    IsoIcon(kind: category.icon, size: 32)
                    Spacer(minLength: 0)
                    Text(category.range)
                        .font(.system(size: 11, weight: .heavy))
                        .foregroundStyle(AppTheme.brown)
                }
                Text(category.title)
                    .font(.system(size: 18, weight: .heavy))
                    .foregroundStyle(AppTheme.ink)
                    .lineLimit(1)
                Text(category.subtitle)
                    .font(.system(size: 11, weight: .bold))
                    .foregroundStyle(AppTheme.mute)
                    .lineLimit(1)
                HStack(alignment: .firstTextBaseline, spacing: 2) {
                    Text("\(count)")
                        .font(.system(size: 23, weight: .heavy, design: .serif))
                        .foregroundStyle(category.color)
                    Text("張")
                        .font(.system(size: 12, weight: .bold))
                        .foregroundStyle(AppTheme.brown)
                    Spacer(minLength: 0)
                    Image(systemName: "chevron.right")
                        .font(.system(size: 13, weight: .heavy))
                        .foregroundStyle(category.color)
                }
                .padding(.top, 2)
            }
        }
        .padding(12)
        .frame(maxWidth: .infinity, minHeight: 124)
        .background(.white.opacity(0.9), in: RoundedRectangle(cornerRadius: 18))
        .overlay(RoundedRectangle(cornerRadius: 18).stroke(AppTheme.line, lineWidth: 1))
        .shadow(color: AppTheme.primary.opacity(0.05), radius: 10, x: 0, y: 5)
    }
}

private struct FocusCard: View {
    let title: String
    let subtitle: String
    let icon: String
    let color: Color
    var compact = false

    var body: some View {
        HStack(spacing: compact ? 9 : 12) {
            Image(systemName: icon)
                .font(.system(size: compact ? 18 : 22, weight: .semibold))
                .foregroundStyle(.white)
                .frame(width: compact ? 34 : 42, height: compact ? 34 : 42)
                .background(color, in: RoundedRectangle(cornerRadius: compact ? 10 : 12))
            VStack(alignment: .leading, spacing: 3) {
                Text(title)
                    .font(.system(size: compact ? 14 : 16, weight: .heavy))
                    .foregroundStyle(AppTheme.ink)
                    .lineLimit(1)
                    .minimumScaleFactor(0.78)
                Text(subtitle)
                    .font(.system(size: compact ? 11 : 12, weight: .bold))
                    .foregroundStyle(AppTheme.mute)
                    .lineLimit(1)
                    .minimumScaleFactor(0.78)
            }
            Spacer(minLength: 0)
            Image(systemName: "chevron.right")
                .font(.system(size: 12, weight: .bold))
                .foregroundStyle(color)
        }
        .padding(compact ? 11 : 13)
        .frame(maxWidth: .infinity, minHeight: compact ? 58 : 68)
        .background(.white.opacity(0.9), in: RoundedRectangle(cornerRadius: 16))
        .overlay(RoundedRectangle(cornerRadius: 16).stroke(AppTheme.line, lineWidth: 1))
    }
}

private struct SeriesTile: View {
    let seriesId: String
    let title: String
    let range: String
    let icon: IsoIconKind
    let count: Int

    var body: some View {
        VStack(spacing: 5) {
            HStack {
                IsoIcon(kind: icon, size: 34)
                Spacer(minLength: 0)
                Text(range)
                    .font(.system(size: 10, weight: .heavy))
                    .foregroundStyle(AppTheme.brown)
            }
            Text(title)
                .font(.system(size: 16, weight: .heavy))
                .foregroundStyle(AppTheme.ink)
                .frame(maxWidth: .infinity, alignment: .leading)
            HStack(alignment: .firstTextBaseline, spacing: 2) {
                Text("\(count)")
                    .font(.system(size: 21, weight: .heavy, design: .serif))
                    .foregroundStyle(AppTheme.color(for: seriesId))
                Text("張")
                    .font(.system(size: 12, weight: .bold))
                    .foregroundStyle(AppTheme.brown)
                Spacer(minLength: 0)
                Image(systemName: "chevron.right")
                    .font(.system(size: 12, weight: .heavy))
                    .foregroundStyle(AppTheme.brown)
            }
            .padding(.top, 4)
        }
        .padding(12)
        .frame(maxWidth: .infinity, minHeight: 112)
        .background(.white.opacity(0.88), in: RoundedRectangle(cornerRadius: 16))
        .overlay(RoundedRectangle(cornerRadius: 16).stroke(AppTheme.line, lineWidth: 1))
        .shadow(color: AppTheme.primary.opacity(0.05), radius: 10, x: 0, y: 5)
    }
}

private struct FeaturedArticleCard: View {
    let article: Article
    let locked: Bool

    var body: some View {
        VStack(spacing: 8) {
            ZStack(alignment: .topTrailing) {
                ResourceJPEG(name: article.imageAssetName)
                    .aspectRatio(3/4, contentMode: .fill)
                    .frame(width: 124, height: 162)
                    .clipShape(RoundedRectangle(cornerRadius: 14))
                    .overlay {
                        if locked {
                            Color.black.opacity(0.34)
                            Image(systemName: "lock.fill")
                                .font(.system(size: 22, weight: .semibold))
                                .foregroundStyle(.white)
                        }
                    }
                    .clipShape(RoundedRectangle(cornerRadius: 14))
                Text("第 \(article.id) 條")
                    .font(.system(size: 10, weight: .bold))
                    .padding(.horizontal, 7)
                    .padding(.vertical, 4)
                    .background(.white.opacity(0.86), in: Capsule())
                    .padding(8)
            }
            Text(article.title_zh)
                .font(.system(size: 13, weight: .heavy))
                .foregroundStyle(AppTheme.ink)
                .multilineTextAlignment(.center)
                .lineLimit(2)
                .frame(width: 124, height: 36)
        }
        .padding(10)
        .background(.white.opacity(0.88), in: RoundedRectangle(cornerRadius: 18))
        .overlay(RoundedRectangle(cornerRadius: 18).stroke(AppTheme.line, lineWidth: 1))
    }
}

private struct QuickActionCard<Destination: View>: View {
    let title: String
    let subtitle: String
    let icon: String
    let destination: () -> Destination

    var body: some View {
        NavigationLink(destination: destination()) {
            HStack(spacing: 12) {
                Image(systemName: icon)
                    .font(.system(size: 24, weight: .medium))
                    .foregroundStyle(AppTheme.brown)
                    .frame(width: 34)
                VStack(alignment: .leading, spacing: 3) {
                    Text(title)
                        .font(.system(size: 16, weight: .heavy))
                        .foregroundStyle(AppTheme.ink)
                    Text(subtitle)
                        .font(.system(size: 13, weight: .semibold))
                        .foregroundStyle(AppTheme.mute)
                        .lineLimit(1)
                }
                Spacer(minLength: 0)
            }
            .padding(12)
            .frame(minHeight: 68)
            .background(.white.opacity(0.88), in: RoundedRectangle(cornerRadius: 15))
            .overlay(RoundedRectangle(cornerRadius: 15).stroke(AppTheme.line, lineWidth: 1))
        }
        .buttonStyle(.plain)
    }
}

// MARK: - Legacy big series card kept for chapter-level reuse if needed.

private struct BigSeriesCard: View {
    let seriesId: String
    let title: String
    let en: String
    let range: String
    let icon: IsoIconKind
    let count: Int

    var body: some View {
        HStack(spacing: 0) {
            VStack(alignment: .leading, spacing: 6) {
                Text(en)
                    .font(.custom("Times New Roman", size: 10))
                    .italic().kerning(1.8)
                    .foregroundStyle(AppTheme.mute)
                    .padding(.horizontal, 8).padding(.vertical, 3)
                    .background(AppTheme.line, in: Capsule())
                Text(title)
                    .font(.system(size: 26, weight: .heavy))
                    .foregroundStyle(AppTheme.primary)
                Text(range)
                    .font(.system(size: 11))
                    .foregroundStyle(AppTheme.mute)
                Spacer()
                HStack(alignment: .firstTextBaseline, spacing: 2) {
                    Text("\(count)")
                        .font(.custom("Times New Roman", size: 32))
                        .italic()
                        .foregroundStyle(AppTheme.color(for: seriesId))
                    Text("張")
                        .font(.system(size: 13, weight: .semibold))
                        .foregroundStyle(AppTheme.mute)
                }
            }
            .padding(.leading, 20).padding(.vertical, 18)
            Spacer()
            IsoIcon(kind: icon, size: 110)
                .padding(.trailing, 12).padding(.vertical, 10)
        }
        .frame(minHeight: 130)
        .background(AppTheme.kraft, in: RoundedRectangle(cornerRadius: 16))
        .overlay(RoundedRectangle(cornerRadius: 16).stroke(AppTheme.line, lineWidth: 1))
    }
}

// MARK: - Chapter list inside a series

struct SeriesChapterListView: View {
    let seriesId: String
    let seriesTitle: String
    @EnvironmentObject var store: ArticleStore

    private func iconKind(_ id: String) -> IsoIconKind {
        switch id {
        case "01": return .flame;      case "02": return .boxBasic
        case "03": return .lightbulb;  case "04": return .gear
        case "05": return .stairSmall; case "06": return .wheelchair
        case "07": return .boxBand
        default: return .gear
        }
    }

    var body: some View {
        ZStack {
            AppTheme.paper.ignoresSafeArea()
            List(store.chapters(inSeries: seriesId)) { ch in
                NavigationLink { ChapterGridView(chapter: ch) } label: {
                    HStack(spacing: 12) {
                        IsoIcon(kind: iconKind(ch.id), size: 40)
                        VStack(alignment: .leading, spacing: 3) {
                            Text("Ch \(ch.id)")
                                .font(.custom("Times New Roman", size: 11))
                                .italic().kerning(1.8)
                                .foregroundStyle(AppTheme.rust)
                            Text(ch.title_zh)
                                .font(.system(size: 16, weight: .bold))
                                .foregroundStyle(AppTheme.primary)
                            Text(ch.intro)
                                .font(.system(size: 11))
                                .foregroundStyle(AppTheme.mute)
                                .lineLimit(1)
                        }
                        Spacer()
                        Text("\(store.articles(inChapter: ch.id).count)")
                            .font(.custom("Times New Roman", size: 14))
                            .italic().foregroundStyle(AppTheme.mute)
                    }
                    .padding(.vertical, 10)
                }
                .listRowBackground(AppTheme.paper)
                .listRowSeparatorTint(AppTheme.line)
            }
            .listStyle(.plain)
            .scrollContentBackground(.hidden)
        }
        .navigationTitle(seriesTitle)
    }
}

struct CategoryChapterListView: View {
    let title: String
    let chapterIDs: [String]
    @EnvironmentObject var store: ArticleStore

    private var chapters: [Chapter] {
        let order = Dictionary(uniqueKeysWithValues: chapterIDs.enumerated().map { ($0.element, $0.offset) })
        return store.allChapters
            .filter { chapterIDs.contains($0.id) }
            .sorted { (order[$0.id] ?? 999) < (order[$1.id] ?? 999) }
    }

    private func iconKind(_ id: String) -> IsoIconKind {
        switch id {
        case "01": return .flame
        case "02": return .boxBasic
        case "03": return .lightbulb
        case "04": return .gear
        case "05": return .favFire
        case "06": return .stairSmall
        case "07": return .boxBand
        case "08": return .favEquip
        default: return .gear
        }
    }

    var body: some View {
        ZStack {
            AppTheme.paper.ignoresSafeArea()
            ScrollView {
                LazyVStack(spacing: 12) {
                    ForEach(chapters) { ch in
                        NavigationLink { ChapterGridView(chapter: ch) } label: {
                            HStack(spacing: 14) {
                                IsoIcon(kind: iconKind(ch.id), size: 42)
                                VStack(alignment: .leading, spacing: 4) {
                                    HStack(spacing: 8) {
                                        Text("Ch \(ch.id)")
                                            .font(.system(size: 11, weight: .heavy))
                                            .foregroundStyle(AppTheme.rust)
                                        Text("\(store.articles(inChapter: ch.id).count) 張")
                                            .font(.system(size: 11, weight: .bold))
                                            .foregroundStyle(AppTheme.mute)
                                    }
                                    Text(ch.title_zh)
                                        .font(.system(size: 17, weight: .heavy))
                                        .foregroundStyle(AppTheme.ink)
                                    Text(ch.intro)
                                        .font(.system(size: 12, weight: .semibold))
                                        .foregroundStyle(AppTheme.mute)
                                        .lineLimit(2)
                                }
                                Spacer()
                                Image(systemName: "chevron.right")
                                    .font(.system(size: 14, weight: .heavy))
                                    .foregroundStyle(AppTheme.rust)
                            }
                            .padding(14)
                            .background(.white.opacity(0.9), in: RoundedRectangle(cornerRadius: 18))
                            .overlay(RoundedRectangle(cornerRadius: 18).stroke(AppTheme.line, lineWidth: 1))
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding(16)
                Spacer().frame(height: 84)
            }
        }
        .navigationTitle(title)
        .navigationBarTitleDisplayMode(.inline)
    }
}

// MARK: - Thumbnail grid for one chapter

struct ChapterGridView: View {
    let chapter: Chapter
    @EnvironmentObject var store: ArticleStore
    @EnvironmentObject var iap: IAPManager

    private let cols = [GridItem(.adaptive(minimum: 150), spacing: 12)]

    var body: some View {
        ZStack {
            AppTheme.paper.ignoresSafeArea()
            ScrollView {
                LazyVGrid(columns: cols, spacing: 12) {
                    ForEach(store.articles(inChapter: chapter.id)) { article in
                        let canAccess = iap.canAccess(article: article,
                                                       allArticles: store.allArticles)
                        NavigationLink {
                            if canAccess { ArticleDetailView(article: article) }
                            else { PaywallView() }
                        } label: {
                            ThumbnailCard(article: article, locked: !canAccess)
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding(16)
                Spacer().frame(height: 80)
            }
        }
        .navigationTitle("Ch\(chapter.id) \(chapter.title_zh)")
        .navigationBarTitleDisplayMode(.inline)
    }
}

private struct ThumbnailCard: View {
    let article: Article
    let locked: Bool

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            ZStack(alignment: .topTrailing) {
                ResourceJPEG(name: article.imageAssetName)
                    .aspectRatio(3/4, contentMode: .fill)
                    .frame(maxWidth: .infinity)
                    .clipShape(RoundedRectangle(cornerRadius: 10))
                    .overlay {
                        if locked {
                            Color.black.opacity(0.42)
                                .clipShape(RoundedRectangle(cornerRadius: 10))
                            Image(systemName: "lock.fill")
                                .foregroundStyle(.white).font(.title2)
                        }
                    }
                Text(article.id)
                    .font(.custom("Times New Roman", size: 10)).italic()
                    .padding(.horizontal, 6).padding(.vertical, 2)
                    .background(.thinMaterial, in: Capsule())
                    .padding(6)
            }
            Text(article.title_zh)
                .font(.system(size: 12, weight: .bold))
                .foregroundStyle(AppTheme.primary)
                .lineLimit(2)
        }
        .padding(10)
        .background(AppTheme.kraft, in: RoundedRectangle(cornerRadius: 14))
        .overlay(RoundedRectangle(cornerRadius: 14).stroke(AppTheme.line, lineWidth: 1))
    }
}
