import Foundation

struct Game: Identifiable, Codable {
    let label: String
    let url: String
    let downloadURL: String?

    var id: String { url }

    enum CodingKeys: String, CodingKey {
        case label
        case url
        case downloadURL
    }
}
