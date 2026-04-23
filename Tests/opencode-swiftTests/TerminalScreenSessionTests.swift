import XCTest
@testable import OpenCodeSwift

final class TerminalScreenSessionTests: XCTestCase {
    func testBeginAndEndAlternateScreen() throws {
        var session = TerminalScreenSession()

        XCTAssertFalse(session.isUsingAlternateScreen)
        XCTAssertEqual(session.begin(), "\u{001B}[?1049h\u{001B}[H")
        XCTAssertTrue(session.isUsingAlternateScreen)
        XCTAssertEqual(session.end(), "\u{001B}[?1049l")
        XCTAssertFalse(session.isUsingAlternateScreen)
    }

    func testBeginAndEndAreIdempotent() throws {
        var session = TerminalScreenSession()

        XCTAssertEqual(session.begin(), "\u{001B}[?1049h\u{001B}[H")
        XCTAssertEqual(session.begin(), "")
        XCTAssertEqual(session.end(), "\u{001B}[?1049l")
        XCTAssertEqual(session.end(), "")
    }

    static var allTests = [
        ("testBeginAndEndAlternateScreen", testBeginAndEndAlternateScreen),
        ("testBeginAndEndAreIdempotent", testBeginAndEndAreIdempotent),
    ]
}
