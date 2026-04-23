import XCTest

import opencode_swiftTests

var tests = [XCTestCaseEntry]()
tests += ImplementationTaskBoardTests.allTests()
tests += TerminalScreenSessionTests.allTests()
XCTMain(tests)
