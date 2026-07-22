//
//  OnboardingView.swift
//  消防法規全圖解
//
//  3-page intro shown on first launch.
//

import SwiftUI

struct OnboardingView: View {
    let onFinish: () -> Void
    @State private var page = 0

    var body: some View {
        VStack {
            HStack {
                Spacer()
                Button("略過") { onFinish() }
                    .font(.system(size: 14, weight: .bold))
                    .foregroundStyle(AppTheme.mute)
                    .padding(.top, 14)
                    .padding(.trailing, 20)
            }
            TabView(selection: $page) {
                isoHousePage(
                    title: "消防法規全圖解",
                    body: "250 張消防設備、避難、排煙與警報圖解，前 20 張可免費預覽。"
                ).tag(0)

                onboardPage(
                    icon: "lock.open.display",
                    title: "一次買斷完整版",
                    body: "NT$390 解鎖全部圖解、法規全文、常用條文、設置判定與官方資源。",
                    color: AppTheme.structSeries
                ).tag(1)
            }
            .tabViewStyle(.page)
            .indexViewStyle(.page(backgroundDisplayMode: .always))
            .background(AppTheme.paperBG.ignoresSafeArea())

            Button(page < 1 ? "下一步" : "開始使用") {
                if page < 1 {
                    withAnimation { page += 1 }
                } else {
                    onFinish()
                }
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 14)
            .background(AppTheme.primary, in: RoundedRectangle(cornerRadius: 12))
            .foregroundStyle(.white)
            .padding()
        }
    }

    private func onboardPage(icon: String, title: String, body: String, color: Color) -> some View {
        VStack(spacing: 22) {
            Spacer()
            Image(systemName: icon).font(.system(size: 84)).foregroundStyle(color)
            Text(title).font(.largeTitle.bold())
            Text(body)
                .font(.body)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal, 32)
            Spacer()
        }
    }

    private func isoHousePage(title: String, body: String) -> some View {
        VStack(spacing: 22) {
            Spacer()
            IsoHouseView(size: 220)
            Text(title).font(.largeTitle.bold())
            Text(body)
                .font(.body)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal, 32)
            Spacer()
        }
    }
}

#Preview {
    OnboardingView(onFinish: {})
}
