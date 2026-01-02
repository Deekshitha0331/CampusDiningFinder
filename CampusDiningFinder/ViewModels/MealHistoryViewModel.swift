
import Foundation

@MainActor
class MealHistoryViewModel: ObservableObject {
    @Published var history: [MealHistoryEntry] = []
    
    init() {
        loadMockHistory()
    }
    
    
    private func loadMockHistory() {
        history = [
            MealHistoryEntry(
                itemName: "Veggie Omelette",
                hallName: "Memorial Union Dining",
                mealTime: .breakfast,
                date: Date()
            ),
            MealHistoryEntry(
                itemName: "Grilled Chicken Bowl",
                hallName: "Barrett Dining",
                mealTime: .lunch,
                date: Date()
            ),
            MealHistoryEntry(
                itemName: "Pasta Marinara",
                hallName: "Manzanita Dining",
                mealTime: .dinner,
                date: Date()
            )
        ]
    }
    
    func addEntry(menuItem: MenuItem, hall: DiningHall) {
        let entry = MealHistoryEntry(
            itemName: menuItem.name,
            hallName: hall.name,
            mealTime: menuItem.mealTime,
            date: Date()
        )
        history.insert(entry, at: 0)
    }
}
