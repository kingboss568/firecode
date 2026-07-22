//
//  FARCalculatorView.swift
//  容積率計算 (Floor Area Ratio)
//
//  公式：FAR = 總樓地板面積 ÷ 基地面積
//  依據：建築技術規則建築設計施工編 §161
//

import SwiftUI

struct FARCalculatorView: View {
    @State private var siteArea: String = ""        // 基地面積 (㎡)
    @State private var totalFloorArea: String = ""  // 總樓地板面積 (㎡)
    @State private var legalFAR: String = "225"     // 法定容積率 (%)，預設第三種住宅區

    private var siteVal: Double { Double(siteArea) ?? 0 }
    private var floorVal: Double { Double(totalFloorArea) ?? 0 }
    private var legalVal: Double { Double(legalFAR) ?? 0 }
    private var actualFAR: Double { siteVal > 0 ? (floorVal / siteVal) * 100 : 0 }
    private var status: ResultStatus {
        guard legalVal > 0, siteVal > 0 else { return .pending }
        return actualFAR <= legalVal ? .pass : .fail
    }
    private var maxFloorArea: Double { siteVal * legalVal / 100 }
    private var remaining: Double { maxFloorArea - floorVal }

    var body: some View {
        Form {
            Section("輸入") {
                LabeledNumberField(label: "基地面積", value: $siteArea, unit: "㎡")
                LabeledNumberField(label: "總樓地板面積", value: $totalFloorArea, unit: "㎡")
                LabeledNumberField(label: "法定容積率", value: $legalFAR, unit: "%")
                Text("常見：第二種住宅 180% / 第三種 225% / 商業區 360–800%")
                    .font(.caption2).foregroundStyle(.secondary)
            }

            Section("計算結果") {
                ResultRow(label: "實際容積率", value: String(format: "%.1f%%", actualFAR), status: status)
                ResultRow(label: "可用樓地板上限", value: String(format: "%.2f ㎡", maxFloorArea))
                ResultRow(label: "剩餘可建", value: String(format: "%.2f ㎡", remaining),
                          status: remaining >= 0 ? .pass : .fail)
            }

            Section("公式") {
                Text("容積率 = 總樓地板面積 ÷ 基地面積 × 100%")
                Text("可用上限 = 基地面積 × 法定容積率")
                    .font(.subheadline).foregroundStyle(.secondary)
            }

            DisclaimerSection()
        }
    }
}

#Preview { NavigationStack { FARCalculatorView() } }
