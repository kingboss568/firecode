//
//  FireDecisionView.swift
//  消防法規全圖解
//

import SwiftUI

struct FireDecisionView: View {
    @State private var floorArea = 500.0
    @State private var floors = 5.0
    @State private var isBasement = false
    @State private var isWindowless = false
    @State private var occupancy = OccupancyType.general

    private var recommendations: [String] {
        var rows: [String] = []
        if floorArea >= occupancy.hydrantArea || floors >= 6 || isBasement || isWindowless {
            rows.append("檢討室內消防栓設備：設置標準第15條、第34條")
        }
        if floorArea >= occupancy.sprinklerArea || floors >= 11 || isBasement {
            rows.append("檢討自動撒水設備：設置標準第17條、第47條")
        }
        if floorArea >= 500 || isWindowless {
            rows.append("檢討排煙設備：設置標準第28條、第188條")
        }
        rows.append("正式設計仍應由消防專業人員依完整條文與主管機關見解判斷")
        return rows
    }

    var body: some View {
        NavigationStack {
            ZStack {
                AppTheme.paper.ignoresSafeArea()
                ScrollView {
                    VStack(alignment: .leading, spacing: 18) {
                        header
                        inputPanel
                        resultPanel
                        Spacer().frame(height: 104)
                    }
                    .padding(.horizontal, 20)
                    .padding(.top, 54)
                }
            }
        }
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("FIRE CODE CHECK")
                .font(.system(size: 9, weight: .medium))
                .italic()
                .kerning(3)
                .foregroundStyle(AppTheme.mute)
            Text("設置判定")
                .font(.system(size: 34, weight: .heavy))
                .foregroundStyle(AppTheme.primary)
            Text("輸入基本條件，快速提示常見需檢討之消防安全設備。")
                .font(.system(size: 13, weight: .medium))
                .foregroundStyle(AppTheme.mute)
            Rectangle().fill(AppTheme.line).frame(height: 1).padding(.top, 4)
        }
    }

    private var inputPanel: some View {
        VStack(spacing: 16) {
            Picker("場所類型", selection: $occupancy) {
                ForEach(OccupancyType.allCases) { type in
                    Text(type.title).tag(type)
                }
            }
            .pickerStyle(.segmented)

            valueSlider(title: "單層樓地板面積", value: $floorArea, range: 50...3000, unit: "平方公尺")
            valueSlider(title: "建築樓層數", value: $floors, range: 1...20, unit: "層")

            Toggle("地下層", isOn: $isBasement)
            Toggle("無開口樓層", isOn: $isWindowless)
        }
        .padding(16)
        .background(.white, in: RoundedRectangle(cornerRadius: 14))
        .overlay(RoundedRectangle(cornerRadius: 14).stroke(AppTheme.line, lineWidth: 1))
    }

    private var resultPanel: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("初步提示")
                .font(.system(size: 20, weight: .heavy))
            ForEach(recommendations, id: \.self) { item in
                HStack(alignment: .top, spacing: 10) {
                    Image(systemName: item.hasPrefix("正式") ? "exclamationmark.triangle.fill" : "checkmark.seal.fill")
                        .foregroundStyle(item.hasPrefix("正式") ? AppTheme.gold : AppTheme.leaf)
                    Text(item)
                        .font(.system(size: 14, weight: .semibold))
                        .lineSpacing(3)
                }
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(16)
        .background(AppTheme.kraft, in: RoundedRectangle(cornerRadius: 14))
    }

    private func valueSlider(title: String, value: Binding<Double>, range: ClosedRange<Double>, unit: String) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Text(title).font(.system(size: 14, weight: .bold))
                Spacer()
                Text("\(Int(value.wrappedValue)) \(unit)")
                    .font(.system(size: 13, weight: .heavy))
                    .foregroundStyle(AppTheme.rust)
            }
            Slider(value: value, in: range, step: 1)
                .tint(AppTheme.rust)
        }
    }
}

private enum OccupancyType: String, CaseIterable, Identifiable {
    case publicUse
    case general
    case school

    var id: String { rawValue }

    var title: String {
        switch self {
        case .publicUse: return "公眾使用"
        case .general: return "一般場所"
        case .school: return "學校教室"
        }
    }

    var hydrantArea: Double {
        switch self {
        case .publicUse: return 300
        case .general: return 500
        case .school: return 1400
        }
    }

    var sprinklerArea: Double {
        switch self {
        case .publicUse: return 300
        case .general: return 1500
        case .school: return 1500
        }
    }
}

#Preview {
    FireDecisionView()
}
