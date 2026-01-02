import SwiftUI
import Firebase

@main
struct CampusDiningFinderApp: App {
    @StateObject private var authVM = AuthViewModel()
    @StateObject private var diningVM = DiningHallsViewModel()
    @StateObject private var mealHistoryVM = MealHistoryViewModel()

   
    let persistence = PersistenceController.shared

    init() {
        FirebaseApp.configure()
    }

    var body: some Scene {
        WindowGroup {
            NavigationStack {
                if authVM.isAuthenticated {
                    DashboardView()
                } else {
                    RegisterView()
                }
            }
            .environment(\.managedObjectContext, persistence.container.viewContext)
            .environmentObject(authVM)
            .environmentObject(diningVM)
            .environmentObject(mealHistoryVM)
        }
    }
}
