//
//  FireCommonClausesView.swift
//  消防法規全圖解
//

import SwiftUI

struct FireCommonClausesView: View {
    private let groups: [FireClauseGroup] = [
        .init(title: "設置判定", subtitle: "場所、樓層、面積門檻", rows: [
            .init(article: "設置標準 第15條", title: "室內消防栓設備", note: "依樓層、用途及樓地板面積判斷是否設置。"),
            .init(article: "設置標準 第17條", title: "自動撒水設備", note: "高層、地下層、甲類場所與特定照護機構需特別留意。"),
            .init(article: "設置標準 第28條", title: "排煙設備", note: "特定用途、無開口樓層與大面積居室需檢討排煙。")
        ]),
        .init(title: "設備規格", subtitle: "配置距離、壓力、容量", rows: [
            .init(article: "設置標準 第34條", title: "消防栓水平距離", note: "各層任一點至消防栓接頭之水平距離應在二十五公尺以下。"),
            .init(article: "設置標準 第47條", title: "撒水頭淨空", note: "迴水板下方與水平方向之規定範圍應保持淨空。"),
            .init(article: "設置標準 第188條", title: "排煙口與防煙區劃", note: "任一位置至排煙口水平距離、防煙壁與手動開關高度均需檢討。")
        ]),
        .init(title: "避難標示", subtitle: "標示燈、方向指示、緊急照明", rows: [
            .init(article: "設置標準 第10條", title: "避難逃生設備種類", note: "包含標示設備、避難器具與緊急照明設備。"),
            .init(article: "設置標準 第146條", title: "標示設備免設條件", note: "需確認可視距離、步行距離與樓層條件。")
        ])
    ]

    var body: some View {
        NavigationStack {
            ZStack {
                AppTheme.paper.ignoresSafeArea()
                ScrollView {
                    VStack(alignment: .leading, spacing: 18) {
                        Text("QUICK REFERENCE")
                            .font(.system(size: 9, weight: .medium))
                            .italic()
                            .kerning(3)
                            .foregroundStyle(AppTheme.mute)
                        Text("常用法條")
                            .font(.system(size: 34, weight: .heavy))
                            .foregroundStyle(AppTheme.primary)
                        Rectangle().fill(AppTheme.line).frame(height: 1)

                        ForEach(groups) { group in
                            VStack(alignment: .leading, spacing: 10) {
                                HStack(alignment: .firstTextBaseline) {
                                    Text(group.title)
                                        .font(.system(size: 20, weight: .heavy))
                                    Spacer()
                                    Text(group.subtitle)
                                        .font(.system(size: 11, weight: .semibold))
                                        .foregroundStyle(AppTheme.mute)
                                }
                                ForEach(group.rows) { row in
                                    VStack(alignment: .leading, spacing: 5) {
                                        Text(row.article)
                                            .font(.system(size: 12, weight: .bold))
                                            .foregroundStyle(AppTheme.rust)
                                        Text(row.title)
                                            .font(.system(size: 17, weight: .heavy))
                                        Text(row.note)
                                            .font(.system(size: 13))
                                            .foregroundStyle(AppTheme.mute)
                                            .lineSpacing(3)
                                    }
                                    .frame(maxWidth: .infinity, alignment: .leading)
                                    .padding(14)
                                    .background(.white, in: RoundedRectangle(cornerRadius: 12))
                                    .overlay(RoundedRectangle(cornerRadius: 12).stroke(AppTheme.line, lineWidth: 1))
                                }
                            }
                        }
                        Spacer().frame(height: 104)
                    }
                    .padding(.horizontal, 20)
                    .padding(.top, 54)
                }
            }
        }
    }
}

private struct FireClauseGroup: Identifiable {
    let id = UUID()
    let title: String
    let subtitle: String
    let rows: [FireClauseRow]
}

private struct FireClauseRow: Identifiable {
    let id = UUID()
    let article: String
    let title: String
    let note: String
}

#Preview {
    FireCommonClausesView()
}
