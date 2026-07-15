import Foundation
import SwiftData

@Model
final class Note {
    var title: String
    var body: String
    var timestamp: Date

    init(title: String = "", body: String = "", timestamp: Date = .now) {
        self.title = title
        self.body = body
        self.timestamp = timestamp
    }
}
