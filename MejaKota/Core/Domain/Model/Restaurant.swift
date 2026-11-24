import Foundation

struct Restaurant: Equatable, Identifiable {
    let id: String
    let name: String
    let city: String?
    let rating: Double?
    let imageURL: URL?
}
