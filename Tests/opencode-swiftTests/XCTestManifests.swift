import XCTest

#if !canImport(ObjectiveC)
public func allTests() -> [XCTestCaseEntry] {
    return [
        testCase(ImplementationTaskBoardTests.allTests),
        testCase(TerminalScreenSessionTests.allTests),
    ]
}
#endif
