import SwiftUI
import MapKit

struct DiningHallDetailView: View {
    let hall: DiningHall   
    @Environment(\.managedObjectContext) private var context

    
    var body: some View {
        List {
        
            Section(header: Text("Details")) {
                Text("Description: \(hall.description)")
                Text("Coordinates: \(hall.latitude), \(hall.longitude)")
            }
       
            Section(header: Text("Actions")) {
                
                // View Menu Options
                NavigationLink("View Menu Options") {
                    MenuOptionsView(viewModel: MenuViewModel(hall: hall))
                }
                
                // View on Map
                NavigationLink("View on Map") {
                    MapViewScreen(
                        diningHallName: hall.name,
                        coordinate: hall.coordinate
                    )
                }
                NavigationLink("Get Directions") {
                    DirectionsView(
                        hallName: hall.name,
                        coordinate: hall.coordinate
                    )
                }
                
                
                Button("Save Favorite Dining Hall") {
                    saveFavorite()
                }

            }
        }
        .navigationTitle(hall.name)
    }
    func saveFavorite() {
            let favorite = FavoriteHall(context: context)
            favorite.id = hall.id
            favorite.name = hall.name
            favorite.latitude = hall.latitude
            favorite.longitude = hall.longitude

            do {
                try context.save()
                print("Saved \(hall.name) to favorites!")
            } catch {
                print("Core Data save error: \(error.localizedDescription)")
            }
        }
    }
