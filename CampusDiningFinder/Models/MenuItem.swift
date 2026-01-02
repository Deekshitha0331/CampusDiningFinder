
import Foundation

enum MealTime: String, Codable, CaseIterable, Hashable {
    case breakfast
    case lunch
    case dinner
    
    var displayName: String {
        rawValue.capitalized
    }
}

struct MenuItem: Identifiable, Codable, Hashable {
    let id: UUID = UUID()
    let hallId: String
    let name: String
    let mealTime: MealTime
}
