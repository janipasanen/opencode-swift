import Foundation
import OpenCodeSwift

let arguments = Array(CommandLine.arguments.dropFirst())
let currentDirectory = URL(fileURLWithPath: FileManager.default.currentDirectoryPath, isDirectory: true)
let taskBoardURL = currentDirectory.appendingPathComponent("docs/implementation-tasks.md")

do {
    let taskBoard = try ImplementationTaskBoard.load(from: taskBoardURL)

    if arguments.isEmpty || arguments.contains("tasks") {
        print(taskBoard.report())
    } else {
        fputs("Usage: opencode-swift [tasks]\n", stderr)
        exit(1)
    }
} catch {
    fputs("opencode-swift: failed to load task board: \(error)\n", stderr)
    exit(1)
}
