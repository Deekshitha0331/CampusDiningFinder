import Foundation

@MainActor
class MenuViewModel: ObservableObject {
    @Published var menuItems: [MenuItem] = []
    let hall: DiningHall
    @Published var isLoading = false
    @Published var errorMessage: String?
    
    init(hall: DiningHall) {
        self.hall = hall
        Task {
            await loadMenu()
        }
    }
    
    func loadMenu() async {
        isLoading = true
        errorMessage = nil
        
        do {
            let items = try await ApiService.shared.fetchMenu(for: hall.id)
            menuItems = items
        } catch {
            errorMessage = "Failed to load menu: \(error.localizedDescription)"
        }
        
        isLoading = false
    }
    
    var groupedByMealTime: [MealTime: [MenuItem]] {
        Dictionary(grouping: menuItems, by: \.mealTime)
    }
}
