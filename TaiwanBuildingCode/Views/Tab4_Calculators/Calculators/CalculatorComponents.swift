//
//  CalculatorComponents.swift
//  Shared building blocks used by every calculator view.
//

import SwiftUI

enum ResultStatus {
    case pass, warn, fail, pending

    var color: Color {
        switch self {
        case .pass:    return AppTheme.pass
        case .warn:    return AppTheme.warn
        case .fail:    return AppTheme.fail
        case .pending: return .secondary
        }
    }

    var label: String {
        switch self {
        case .pass:    return "✅ 合格"
        case .warn:    return "⚠️ 需注意"
        case .fail:    return "❌ 不合格"
        case .pending: return "—"
        }
    }
}

// MARK: - Labeled number input

struct LabeledNumberField: View {
    let label: String
    @Binding var value: String
    let unit: String

    var body: some View {
        HStack {
            Text(label).frame(width: 130, alignment: .leading)
            TextField("輸入數值", text: $value)
                .keyboardType(.decimalPad)
                .multilineTextAlignment(.trailing)
            Text(unit).foregroundStyle(.secondary).frame(width: 40, alignment: .trailing)
        }
    }
}

// MARK: - Result row with traffic-light coloring

struct ResultRow: View {
    let label: String
    let value: String
    var status: ResultStatus = .pending

    var body: some View {
        HStack {
            Text(label)
            Spacer()
            Text(value).font(.body.bold()).foregroundStyle(status.color)
            if status != .pending {
                Text(status.label).font(.caption).foregroundStyle(status.color)
            }
        }
    }
}

// MARK: - Disclaimer section

struct DisclaimerSection: View {
    var body: some View {
        Section {
            Text(Constants.calculatorDisclaimer)
                .font(.footnote)
                .foregroundStyle(.secondary)
        } header: {
            Text("免責聲明")
        }
    }
}
