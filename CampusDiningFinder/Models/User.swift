
import Foundation

struct User: Identifiable, Codable {
    let id: UUID = UUID()
    var fullName: String
    var asuId: String
    var email: String
    var isVegetarian: Bool
    var isVegan: Bool
    var isGlutenFree: Bool
}
