import XCTest
import class Foundation.Bundle
@testable import OpenCodeSwift

final class ImplementationTaskBoardTests: XCTestCase {
    func testParseMarkdownTaskBoard() throws {
        let markdown = """
        # Implementation Tasks

        ## Current Focus
        - [ ] Terminal shell and screen management

        ## Backlog
        - [x] Prompt editor with history and basic autocomplete
        - [>] Session persistence and replay
        - [ ] Assistant streaming and message rendering
        """

        let board = ImplementationTaskBoard.parse(markdown: markdown)

        XCTAssertEqual(board.tasks.count, 4)
        XCTAssertEqual(board.tasks[0], ImplementationTask(title: "Terminal shell and screen management", status: .todo))
        XCTAssertEqual(board.tasks[1], ImplementationTask(title: "Prompt editor with history and basic autocomplete", status: .done))
        XCTAssertEqual(board.tasks[2], ImplementationTask(title: "Session persistence and replay", status: .inProgress))
        XCTAssertEqual(board.tasks[3], ImplementationTask(title: "Assistant streaming and message rendering", status: .todo))
        XCTAssertEqual(board.nextTask, ImplementationTask(title: "Terminal shell and screen management", status: .todo))
    }

    func testLoadAndReportTaskBoard() throws {
        let directory = FileManager.default.temporaryDirectory.appendingPathComponent(UUID().uuidString, isDirectory: true)
        try FileManager.default.createDirectory(at: directory, withIntermediateDirectories: true, attributes: nil)
        defer {
            try? FileManager.default.removeItem(at: directory)
        }

        let url = directory.appendingPathComponent("implementation-tasks.md")
        try """
        # Implementation Tasks

        - [ ] Terminal shell and screen management
        - [x] Prompt editor with history and basic autocomplete
        """.write(to: url, atomically: true, encoding: .utf8)

        let board = try ImplementationTaskBoard.load(from: url)
        let report = board.report()

        XCTAssertTrue(report.contains("Implementation tasks:"))
        XCTAssertTrue(report.contains("- [ ] Terminal shell and screen management"))
        XCTAssertTrue(report.contains("- [x] Prompt editor with history and basic autocomplete"))
        XCTAssertTrue(report.contains("Next task: Terminal shell and screen management"))
        XCTAssertTrue(report.contains("Status: todo"))
    }

    static var allTests = [
        ("testParseMarkdownTaskBoard", testParseMarkdownTaskBoard),
        ("testLoadAndReportTaskBoard", testLoadAndReportTaskBoard),
    ]
}
