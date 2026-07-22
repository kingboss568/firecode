//
//  FloorAreaCalculatorView.swift
//  樓地板面積 (Floor Area)
//
//  將各層長×寬加總，扣除騎樓、雨遮、陽台、樓梯間。
//  依據：建築技術規則建築設計施工編 §1(5)
//

import SwiftUI

struct FloorAreaCalculatorView: View {
    @State private var floorRows: [FloorRow] = [FloorRow()]
    @State private var arcadeArea: String = ""    // 騎樓 (扣)
    @State private var awningArea: String = ""    // 雨遮 (扣)
    @State private var balconyArea: String = ""   // 陽台 (有條件扣)
    @State private var stairArea: String = ""     // 樓梯間 (有條件扣)

    private var grossTotal: Double { floorRows.map(\.area).reduce(0, +) }
    private var deductions: Double {
        (Double(arcadeArea) ?? 0) +
        (Double(awningArea) ?? 0) +
        (Double(balconyArea) ?? 0) +
        (Double(stairArea) ?? 0)
    }
    private var netTotal: Double { max(0, grossTotal - deductions) }

    var body: some View {
        Form {
            Section("各層樓地板") {
                ForEach($floorRows) { $row in
                    HStack {
                        TextField("層", text: $row.label).frame(width: 60)
                        TextField("長 (m)", text: $row.length).keyboardType(.decimalPad)
                        Text("×")
                        TextField("寬 (m)", text: $row.width).keyboardType(.decimalPad)
                        Text(String(format: "= %.1f", row.area)).foregroundStyle(.secondary)
                    }
                }
                .onDelete { floorRows.remove(atOffsets: $0) }
                Button {
                    floorRows.append(FloorRow(label: "F\(floorRows.count + 1)"))
                } label: {
                    Label("新增一層", systemImage: "plus.circle.fill")
                }
            }

            Section("不計入樓地板（依法）") {
                LabeledNumberField(label: "騎樓",   value: $arcadeArea,  unit: "㎡")
                LabeledNumberField(label: "雨遮",   value: $awningArea,  unit: "㎡")
                LabeledNumberField(label: "陽台",   value: $balconyArea, unit: "㎡")
                LabeledNumberField(label: "樓梯間", value: $stairArea,   unit: "㎡")
                Text("注意：部分扣除有上限，例如雨遮 ≤2.0m 寬才不計，請對照條文。")
                    .font(.caption2).foregroundStyle(.secondary)
            }

            Section("計算結果") {
                ResultRow(label: "毛樓地板總和", value: String(format: "%.2f ㎡", grossTotal))
                ResultRow(label: "扣除合計",    value: String(format: "%.2f ㎡", deductions))
                ResultRow(label: "淨樓地板面積", value: String(format: "%.2f ㎡", netTotal), status: .pass)
            }

            DisclaimerSection()
        }
    }
}

struct FloorRow: Identifiable {
    let id = UUID()
    var label: String = "F1"
    var length: String = ""
    var width: String = ""

    var area: Double {
        let l = Double(length) ?? 0
        let w = Double(width) ?? 0
        return l * w
    }
}

#Preview { NavigationStack { FloorAreaCalculatorView() } }
