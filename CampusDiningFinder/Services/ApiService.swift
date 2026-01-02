
import Foundation

class ApiService {
    static let shared = ApiService()
    
    private init() {}
    
    private let baseURL = "https://raw.githubusercontent.com/Deekshitha0331/campus-dining-data/refs/heads/main"
    
    
    
    func fetchDiningHalls() async throws -> [DiningHall] {
        guard let url = URL(string: "\(baseURL)/dining_halls.json") else {
            throw URLError(.badURL)
        }
        
        let (data, _) = try await URLSession.shared.data(from: url)
        let halls = try JSONDecoder().decode([DiningHall].self, from: data)
        return halls
    }
    
   
    
    func fetchMenu(for hallId: String) async throws -> [MenuItem] {
        // This will call menu_mu.json, menu_barrett.json, menu_manzanita.json
        guard let url = URL(string: "\(baseURL)/menu_\(hallId).json") else {
            throw URLError(.badURL)
        }
        
        let (data, _) = try await URLSession.shared.data(from: url)
        let menuItems = try JSONDecoder().decode([MenuItem].self, from: data)
        return menuItems
    }
}
