import XCTest

#if !canImport(ObjectiveC)
public func allTests() -> [XCTestCaseEntry] {
    return [
        testCase(opencode_swiftTests.allTests),
    ]
}
#endif
