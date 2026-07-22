//
//  CalculatorContainer.swift
//  Routes a CalculatorMeta to the correct concrete view.
//  As you implement more calculators, add cases here.
//

import SwiftUI

struct CalculatorContainer: View {
    let meta: CalculatorMeta

    var body: some View {
        Group {
            switch meta.id {
            // Design 設計篇 (1–10)
            case "far":        FARCalculatorView()
            case "bcr":        BCRCalculatorView()
            case "floorarea":  FloorAreaCalculatorView()
            case "stair":      StairCalculatorView()
            case "parking":    ParkingCalculatorView()
            case "height":     HeightCalculatorView()
            case "openspace":  OpenSpaceCalculatorView()
            case "setback":    SetbackCalculatorView()
            case "corridor":   CorridorCalculatorView()
            case "railing":    RailingCalculatorView()

            // Fire 防火避難 (11–15)
            case "firezone":   FireZoneCalculatorView()
            case "stairdist":  StairDistanceCalculatorView()
            case "evacdist":   EvacDistanceCalculatorView()
            case "elevemerg":  EmergencyElevatorCalculatorView()
            case "firedoor":   FireDoorCalculatorView()

            // Structure 構造篇 (16–22)
            case "liveload":   LiveLoadCalculatorView()
            case "rebarcov":   RebarCoverCalculatorView()
            case "beamdepth":  BeamDepthCalculatorView()
            case "column":     ColumnCalculatorView()
            case "wind":       WindCalculatorView()
            case "seismic":    SeismicCalculatorView()
            case "loadcheck":  LoadCheckCalculatorView()

            // Equipment 設備篇 (23–30)
            case "watercap":   WaterCapacityCalculatorView()
            case "plumbing":   PlumbingFixtureCalculatorView()
            case "ventilate":  VentilationCalculatorView()
            case "elevator":   ElevatorCalculatorView()
            case "hvac":       HVACCalculatorView()
            case "rain":       RainwaterCalculatorView()
            case "windowarea": WindowAreaCalculatorView()
            case "parktower":  ParkTowerCalculatorView()

            default:           FireToolDetailView(meta: meta)
            }
        }
        .navigationTitle(meta.title)
        .navigationBarTitleDisplayMode(.inline)
    }
}

struct FireToolDetailView: View {
    let meta: CalculatorMeta

    var body: some View {
        ZStack {
            AppTheme.paper.ignoresSafeArea()
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    header
                    resultCard
                    checklistCard(title: "快速檢核", rows: checklistRows)
                    checklistCard(title: "應備資料", rows: evidenceRows)
                    Text(Constants.calculatorDisclaimer)
                        .font(.caption)
                        .foregroundStyle(AppTheme.mute)
                        .padding(14)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .background(.white.opacity(0.82), in: RoundedRectangle(cornerRadius: 14))
                        .overlay(RoundedRectangle(cornerRadius: 14).stroke(AppTheme.line, lineWidth: 1))
                }
                .padding(18)
                .padding(.bottom, 96)
            }
        }
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(meta.category.rawValue)
                .font(.system(size: 11, weight: .heavy))
                .kerning(2)
                .foregroundStyle(AppTheme.rust)
            Text(meta.title)
                .font(.system(size: 28, weight: .heavy, design: .serif))
                .foregroundStyle(AppTheme.ink)
            Text(meta.subtitle)
                .font(.system(size: 14, weight: .semibold))
                .foregroundStyle(AppTheme.mute)
            Text(meta.articleRef)
                .font(.system(size: 12, weight: .bold))
                .foregroundStyle(AppTheme.brown)
                .padding(.horizontal, 10)
                .padding(.vertical, 5)
                .background(AppTheme.rust.opacity(0.08), in: Capsule())
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    private var resultCard: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Image(systemName: "checkmark.seal")
                    .font(.system(size: 24, weight: .semibold))
                    .foregroundStyle(AppTheme.rust)
                Text("判定建議")
                    .font(.system(size: 18, weight: .heavy))
                    .foregroundStyle(AppTheme.ink)
            }
            Text("先確認場所用途、樓層位置、樓地板面積與是否屬地下層或無開口樓層，再回到圖解與條文頁核對細項。")
                .font(.system(size: 14, weight: .medium))
                .foregroundStyle(AppTheme.primary)
                .fixedSize(horizontal: false, vertical: true)
        }
        .padding(16)
        .background(.white.opacity(0.88), in: RoundedRectangle(cornerRadius: 16))
        .overlay(RoundedRectangle(cornerRadius: 16).stroke(AppTheme.line, lineWidth: 1))
    }

    private func checklistCard(title: String, rows: [String]) -> some View {
        VStack(alignment: .leading, spacing: 10) {
            Text(title)
                .font(.system(size: 16, weight: .heavy))
                .foregroundStyle(AppTheme.ink)
            ForEach(rows, id: \.self) { row in
                HStack(alignment: .top, spacing: 10) {
                    Image(systemName: "checkmark.circle")
                        .foregroundStyle(AppTheme.rust)
                    Text(row)
                        .font(.system(size: 14, weight: .medium))
                        .foregroundStyle(AppTheme.primary)
                        .fixedSize(horizontal: false, vertical: true)
                }
            }
        }
        .padding(16)
        .background(.white.opacity(0.82), in: RoundedRectangle(cornerRadius: 16))
        .overlay(RoundedRectangle(cornerRadius: 16).stroke(AppTheme.line, lineWidth: 1))
    }

    private var checklistRows: [String] {
        switch meta.category {
        case .threshold:
            return ["確認用途別分類與同棟複合用途。", "比對地下層、樓層數、總樓地板面積。", "列出必設設備與可免設或替代條件。"]
        case .water:
            return ["確認保護範圍是否有盲區。", "檢核水源容量、泵浦壓力與送水口位置。", "檢查天花、梁深、管線是否影響放水。"]
        case .special:
            return ["辨識油類、電氣、機房或化學品危害。", "確認防護區體積、開口與通風條件。", "避免滅火劑與人員停留風險衝突。"]
        case .egress:
            return ["確認警報、標示、照明與避難動線連續。", "排煙區劃與風管穿越需同步檢核。", "救助進入口與消防車動線需可實際接近。"]
        case .inspection:
            return ["建立設備清冊、圖說、照片與測試紀錄。", "缺失依立即危險、限期改善、追蹤項目分級。", "送審與申報前回查官方最新公告。"]
        }
    }

    private var evidenceRows: [String] {
        switch meta.category {
        case .threshold:
            return ["用途清單", "各層平面圖", "樓地板面積表", "現場照片"]
        case .water:
            return ["泵浦規格", "水源容量", "配管平面圖", "末端壓力測試"]
        case .special:
            return ["危害物清單", "防護區尺寸", "設備型錄", "連動測試紀錄"]
        case .egress:
            return ["避難平面圖", "排煙分區圖", "警報分區圖", "標示與照明照片"]
        case .inspection:
            return ["設備清冊", "檢修表", "改善照片", "主管機關函文或公告"]
        }
    }
}
