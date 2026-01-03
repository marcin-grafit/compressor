import SwiftUI

enum DS {
    enum Spacing {
        /// 4pt baseline grid.
        static let x1: CGFloat = 4
        static let x2: CGFloat = 8
        static let x3: CGFloat = 12
        static let x4: CGFloat = 16
        static let x6: CGFloat = 24
        static let x8: CGFloat = 32
    }

    enum Radius {
        static let s: CGFloat = 8
        static let m: CGFloat = 12
    }

    enum Typography {
        static let title = Font.system(size: 20, weight: .semibold)
        static let sectionTitle = Font.system(.headline)
        static let body = Font.system(.body)
        static let secondary = Font.system(.callout)
        static let mono = Font.system(.caption, design: .monospaced)
    }
}


