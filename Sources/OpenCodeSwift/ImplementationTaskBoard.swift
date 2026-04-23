import Foundation

public enum ImplementationTaskStatus: Equatable {
    case todo
    case inProgress
    case done

    fileprivate init(markdownMarker: Character) {
        switch markdownMarker {
        case "x", "X":
            self = .done
        case ">":
            self = .inProgress
        default:
            self = .todo
        }
    }

    fileprivate var checkboxMarker: Character {
        switch self {
        case .todo:
            return " "
        case .inProgress:
            return ">"
        case .done:
            return "x"
        }
    }

    fileprivate var label: String {
        switch self {
        case .todo:
            return "todo"
        case .inProgress:
            return "in progress"
        case .done:
            return "done"
        }
    }
}

public struct ImplementationTask: Equatable {
    public let title: String
    public let status: ImplementationTaskStatus

    public init(title: String, status: ImplementationTaskStatus) {
        self.title = title
        self.status = status
    }
}

public struct ImplementationTaskBoard: Equatable {
    public let tasks: [ImplementationTask]

    public init(tasks: [ImplementationTask]) {
        self.tasks = tasks
    }

    public var openTasks: [ImplementationTask] {
        tasks.filter { $0.status != .done }
    }

    public var nextTask: ImplementationTask? {
        openTasks.first
    }

    public func report() -> String {
        var lines: [String] = ["Implementation tasks:"]

        if tasks.isEmpty {
            lines.append("No tasks found.")
            return lines.joined(separator: "\n")
        }

        for task in tasks {
            lines.append("- [\(task.status.checkboxMarker)] \(task.title)")
        }

        if let nextTask = nextTask {
            lines.append("")
            lines.append("Next task: \(nextTask.title)")
            lines.append("Status: \(nextTask.status.label)")
        }

        return lines.joined(separator: "\n")
    }

    public static func load(from url: URL) throws -> ImplementationTaskBoard {
        let contents = try String(contentsOf: url, encoding: .utf8)
        return parse(markdown: contents)
    }

    public static func parse(markdown: String) -> ImplementationTaskBoard {
        let lines = markdown.components(separatedBy: .newlines)
        var tasks: [ImplementationTask] = []

        for rawLine in lines {
            let line = rawLine.trimmingCharacters(in: .whitespaces)
            guard line.hasPrefix("- [") else {
                continue
            }

            let characters = Array(line)
            guard characters.count >= 6 else {
                continue
            }

            let marker = characters[3]
            guard characters[4] == "]" else {
                continue
            }

            let titleStart = line.index(line.startIndex, offsetBy: 6, limitedBy: line.endIndex) ?? line.endIndex
            let title = String(line[titleStart...]).trimmingCharacters(in: .whitespaces)
            guard !title.isEmpty else {
                continue
            }

            tasks.append(ImplementationTask(title: title, status: ImplementationTaskStatus(markdownMarker: marker)))
        }

        return ImplementationTaskBoard(tasks: tasks)
    }
}
