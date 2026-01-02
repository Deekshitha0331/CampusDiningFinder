import Foundation

@MainActor
class DiningHallsViewModel: ObservableObject {
    @Published var halls: [DiningHall] = []
    @Published var isLoading = false
    @Published var errorMessage: String?
    
    init() {
        Task {
            await loadDiningHalls()
        }
    }
    
    func loadDiningHalls() async {
        isLoading = true
        errorMessage = nil
        
        do {
            let result = try await ApiService.shared.fetchDiningHalls()
            halls = result
        } catch {
            errorMessage = "Failed to load dining halls: \(error.localizedDescription)"
        }
        
        isLoading = false
    }
}
