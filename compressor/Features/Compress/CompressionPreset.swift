import Foundation

enum CompressionPreset: String, CaseIterable, Identifiable, Hashable {
    case balancedH264

    var id: Self { self }

    var displayName: String {
        switch self {
        case .balancedH264:
            return "Balanced (H.264)"
        }
    }
}


