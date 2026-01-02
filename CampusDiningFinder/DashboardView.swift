
import SwiftUI

struct DashboardView: View {
    var body: some View {
        TabView {
            //  Home tab
            HomeDashboardView()
                .tabItem {
                    Label("Home", systemImage: "house.fill")
                }

            //  Dining Halls tab
            NavigationStack {
                DiningHallsView()
            }
            .tabItem {
                Label("Dining", systemImage: "fork.knife")
            }

            //  Meal History tab
            NavigationStack {
                MealHistoryView()
            }
            .tabItem {
                Label("History", systemImage: "clock.fill")
            }

            //  Profile tab
            NavigationStack {
                ProfileView()
            }
            .tabItem {
                Label("Profile", systemImage: "person.circle.fill")
            }
        }
        .accentColor(.blue)
    }
}

