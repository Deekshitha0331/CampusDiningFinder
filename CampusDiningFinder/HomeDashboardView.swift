
import SwiftUI

struct HomeDashboardView: View {
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 25) {
                   
                    Text("Campus Dining Finder")
                        .font(.largeTitle.bold())
                        .padding(.top, 10)

                    Text("Explore dining halls, view menus, and track your favorites — all in one place.")
                        .font(.subheadline)
                        .foregroundColor(.gray)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal)

                  
                    NavigationLink(destination: DiningHallsView()) {
                        DashboardCard(
                            title: "Dining Halls",
                            subtitle: "Find dining halls & menus",
                            imageName: "fork.knife.circle.fill",
                            color: .blue
                        )
                    }

                 
                    NavigationLink(destination: MealHistoryView()) {
                        DashboardCard(
                            title: "Meal History",
                            subtitle: "View saved meals & history",
                            imageName: "clock.fill",
                            color: .orange
                        )
                    }

                   
                    NavigationLink(destination: ProfileView()) {
                        DashboardCard(
                            title: "Profile",
                            subtitle: "Edit preferences & dietary info",
                            imageName: "person.crop.circle.fill",
                            color: .green
                        )
                    }
                }
                .padding()
            }
        }
    }
}


struct DashboardCard: View {
    var title: String
    var subtitle: String
    var imageName: String
    var color: Color

    var body: some View {
        HStack(spacing: 16) {
            Image(systemName: imageName)
                .font(.system(size: 40))
                .foregroundColor(.white)
                .padding()
                .background(color)
                .clipShape(Circle())

            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.headline)
                Text(subtitle)
                    .font(.subheadline)
                    .foregroundColor(.gray)
            }

            Spacer()
            Image(systemName: "chevron.right")
                .foregroundColor(.gray)
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(15)
        .shadow(color: .black.opacity(0.1), radius: 4, x: 0, y: 2)
    }
}
