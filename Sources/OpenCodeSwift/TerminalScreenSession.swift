import Foundation

public struct TerminalScreenSession: Equatable {
    public private(set) var isUsingAlternateScreen = false

    public init() {}

    public mutating func begin() -> String {
        guard !isUsingAlternateScreen else {
            return ""
        }

        isUsingAlternateScreen = true
        return "\u{001B}[?1049h\u{001B}[H"
    }

    public mutating func end() -> String {
        guard isUsingAlternateScreen else {
            return ""
        }

        isUsingAlternateScreen = false
        return "\u{001B}[?1049l"
    }
}
