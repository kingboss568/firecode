//
//  BCRCalculatorView.swift
//  建蔽率計算 (Building Coverage Ratio)
//
//  公式：BCR = 建築面積 ÷ 基地面積
//  依據：建築技術規則建築設計施工編 §25
//

import SwiftUI

struct BCRCalculatorView: View {
    @State private var siteArea: String = ""          // 基地面積 (㎡)
    @State private var buildingArea: String = ""      // 建築面積 (㎡)
    @State private var legalBCR: String = "45"        // 法定建蔽率 (%)，預設第三種住宅區

    private var siteVal: Double { Double(siteArea) ?? 0 }
    private var bldgVal: Double { Double(buildingArea) ?? 0 }
    private var legalVal: Double { Double(legalBCR) ?? 0 }
    private var actualBCR: Double { siteVal > 0 ? (bldgVal / siteVal) * 100 : 0 }
    private var status: ResultStatus {
        guard legalVal > 0, siteVal > 0 else { return .pending }
        return actualBCR <= legalVal ? .pass : .fail
    }
    private var maxBldg: Double { siteVal * legalVal / 100 }
    private var remaining: Double { maxBldg - bldgVal }

    var body: some View {
        Form {
            Section("輸入") {
                LabeledNumberField(label: "基地面積", value: $siteArea, unit: "㎡")
                LabeledNumberField(label: "建築面積", value: $buildingArea, unit: "㎡")
                LabeledNumberField(label: "法定建蔽率", value: $legalBCR, unit: "%")
                Text("常見：第一種住宅 30% / 第二種 35% / 第三種 45% / 商業區 60–80%")
                    .font(.caption2).foregroundStyle(.secondary)
            }

            Section("計算結果") {
                ResultRow(label: "實際建蔽率", value: String(format: "%.1f%%", actualBCR), status: status)
                ResultRow(label: "可建築面積上限", value: String(format: "%.2f ㎡", maxBldg))
                ResultRow(label: "剩餘可建", value: String(format: "%.2f ㎡", remaining),
                          status: remaining >= 0 ? .pass : .fail)
                ResultRow(label: "法定空地", value: String(format: "%.2f ㎡", siteVal - maxBldg))
            }

            Section("公式") {
                Text("建蔽率 = 建築面積 ÷ 基地面積 × 100%")
                Text("法定空地 = 基地面積 × (1 − 建蔽率)")
                    .font(.subheadline).foregroundStyle(.secondary)
            }

            DisclaimerSection()
        }
    }
}

#Preview { NavigationStack { BCRCalculatorView() } }
