
import SwiftUI
import CoreData

struct FavoritesView: View {

    @FetchRequest(
        entity: FavoriteHall.entity(),
        sortDescriptors: []
    ) var favorites: FetchedResults<FavoriteHall>

    var body: some View {
        List {
            if favorites.isEmpty {
                Text("No favorite dining halls yet.")
                    .foregroundColor(.gray)
                    .italic()
                    .padding()
            } else {
                ForEach(favorites) { item in
                    VStack(alignment: .leading, spacing: 4) {
                        Text(item.name ?? "Unknown")
                            .font(.headline)

                        Text("Lat: \(item.latitude),  Lon: \(item.longitude)")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                }
            }
        }
        .navigationTitle("Favorite Dining Halls")
    }
}
