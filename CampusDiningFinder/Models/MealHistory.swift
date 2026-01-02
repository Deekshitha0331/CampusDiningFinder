
import Foundation

struct MealHistoryEntry: Identifiable, Hashable {
    let id: UUID = UUID()
    let itemName: String
    let hallName: String
    let mealTime: MealTime
    let date: Date
}
