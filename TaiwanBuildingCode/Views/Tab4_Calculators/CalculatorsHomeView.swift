//
//  CalculatorsHomeView.swift
//  Tab 4 - 消防工具庫 — 山形屋等角投影設計系統
//  list card: 48px iso icon | title + formula + ref | chevron
//

import SwiftUI

struct CalculatorsHomeView: View {
    @EnvironmentObject var iap: IAPManager

    var body: some View {
        NavigationStack {
            ZStack {
                AppTheme.paper.ignoresSafeArea()
                ScrollView {
                    VStack(alignment: .leading, spacing: 0) {
                        // Title block
                        VStack(alignment: .leading, spacing: 5) {
                            Text("CALCULATORS")
                                .font(.system(size: 9)).italic().kerning(3.2)
                                .foregroundStyle(AppTheme.mute)
                            HStack(alignment: .firstTextBaseline, spacing: 0) {
                                Text("\(CalculatorMeta.all.count)")
                                    .font(.custom("Times New Roman", size: 48))
                                    .italic().foregroundStyle(AppTheme.rust)
                                Text(" 個消防工具")
                                    .font(.system(size: 24, weight: .heavy))
                                    .foregroundStyle(AppTheme.primary)
                            }
                            Rectangle().fill(AppTheme.line).frame(height: 1).padding(.top, 6)
                        }
                        .padding(.horizontal, 22)
                        .padding(.top, 56)
                        .padding(.bottom, 20)

                        // Category sections
                        ForEach(CalcCategory.allCases) { cat in
                            categorySection(cat)
                        }

                        // Unlock row
                        if !iap.isUnlocked {
                            unlockRow
                                .padding(.horizontal, 22)
                                .padding(.top, 12)
                        }

                        Spacer().frame(height: 100)
                    }
                }
            }
            .navigationBarTitleDisplayMode(.inline)
        }
    }

    // MARK: Category section

    @ViewBuilder
    private func categorySection(_ cat: CalcCategory) -> some View {
        VStack(alignment: .leading, spacing: 0) {
            // Section label
            HStack {
                Text(cat.rawValue.uppercased())
                    .font(.system(size: 10)).italic().kerning(3.2)
                    .foregroundStyle(AppTheme.mute)
                Rectangle().fill(AppTheme.line).frame(height: 1)
            }
            .padding(.horizontal, 22)
            .padding(.vertical, 12)

            ForEach(CalculatorMeta.byCategory[cat] ?? []) { meta in
                let canAccess = iap.canAccess(calculatorID: meta.id)
                NavigationLink {
                    if canAccess { CalculatorContainer(meta: meta) }
                    else { PaywallView() }
                } label: {
                    CalcCard(meta: meta, canAccess: canAccess)
                }
                .buttonStyle(.plain)
                Rectangle().fill(AppTheme.line).frame(height: 1).padding(.leading, 82)
            }
        }
    }

    // MARK: Unlock row

    private var unlockRow: some View {
        NavigationLink { PaywallView() } label: {
            HStack(spacing: 14) {
                ZStack {
                    RoundedRectangle(cornerRadius: 10)
                        .fill(AppTheme.rust.opacity(0.12))
                        .frame(width: 48, height: 48)
                    Image(systemName: "lock.open.fill")
                        .font(.system(size: 22))
                        .foregroundStyle(AppTheme.rust)
                }
                VStack(alignment: .leading, spacing: 2) {
                    Text("Pro / 解鎖完整圖解")
                        .font(.system(size: 15, weight: .heavy))
                        .foregroundStyle(AppTheme.rust)
                    Text("一次買斷・解鎖全部圖解與進階工具")
                        .font(.system(size: 11))
                        .foregroundStyle(AppTheme.mute)
                }
                Spacer()
                Image(systemName: "chevron.right")
                    .font(.system(size: 12, weight: .semibold))
                    .foregroundStyle(AppTheme.rust)
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 14)
            .background(AppTheme.rust.opacity(0.06), in: RoundedRectangle(cornerRadius: 14))
            .overlay(RoundedRectangle(cornerRadius: 14).stroke(AppTheme.rust.opacity(0.3), lineWidth: 1.5))
        }
        .buttonStyle(.plain)
    }
}

// MARK: - Calc card

private struct CalcCard: View {
    let meta: CalculatorMeta
    let canAccess: Bool

    private func iconKind(_ id: String) -> IsoIconKind {
        switch id {
        case let value where value.contains("sprinkler") || value.contains("hydrant") || value.contains("water"):
            return .calcGround
        case let value where value.contains("alarm") || value.contains("detector") || value.contains("broadcast"):
            return .calcWindow
        case let value where value.contains("smoke") || value.contains("egress") || value.contains("exit"):
            return .calcStairs
        case let value where value.contains("foam") || value.contains("co2") || value.contains("kitchen"):
            return .flame
        case let value where value.contains("inspection") || value.contains("report") || value.contains("photo"):
            return .calcBox
        default:
            return .calcSlab
        }
    }

    var body: some View {
        HStack(spacing: 12) {
            // Iso icon 48px
            IsoIcon(kind: iconKind(meta.id), size: 48)
                .padding(.leading, 22)

            // Text stack
            VStack(alignment: .leading, spacing: 3) {
                HStack(spacing: 6) {
                    Text(meta.title)
                        .font(.system(size: 15, weight: .heavy))
                        .foregroundStyle(AppTheme.primary)
                    if meta.isFreePreview {
                        Text("FREE")
                            .font(.system(size: 9, weight: .heavy))
                            .kerning(1)
                            .padding(.horizontal, 6).padding(.vertical, 2)
                            .background(Color.green.opacity(0.15), in: Capsule())
                            .foregroundStyle(.green)
                    } else if !canAccess {
                        Image(systemName: "lock.fill")
                            .font(.caption)
                            .foregroundStyle(AppTheme.mute)
                    }
                }
                // Formula (Times New Roman italic)
                Text(meta.subtitle)
                    .font(.custom("Times New Roman", size: 12))
                    .italic().kerning(0.4)
                    .foregroundStyle(AppTheme.mute)
                // Article ref
                Text(meta.articleRef)
                    .font(.custom("Times New Roman", size: 10))
                    .kerning(2.2)
                    .foregroundStyle(AppTheme.mute.opacity(0.7))
            }

            Spacer()

            Image(systemName: "chevron.right")
                .font(.system(size: 12, weight: .semibold))
                .foregroundStyle(AppTheme.mute)
                .padding(.trailing, 22)
        }
        .padding(.vertical, 14)
        .background(AppTheme.paper)
    }
}
