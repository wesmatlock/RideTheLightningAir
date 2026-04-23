import SwiftUI

extension Color {
    static let rtlYellow = Color(red: 1.0, green: 0.85, blue: 0.0)
}

extension ShapeStyle where Self == Color {
    static var rtlYellow: Color { .init(red: 1.0, green: 0.85, blue: 0.0) }
}
