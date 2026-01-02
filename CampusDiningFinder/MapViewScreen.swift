import SwiftUI
import MapKit

struct MapViewScreen: View {
    let diningHallName: String
    let coordinate: CLLocationCoordinate2D

    @State private var region = MKCoordinateRegion()

    var body: some View {
        Map(coordinateRegion: $region, annotationItems: [MapPinItem(coordinate: coordinate, title: diningHallName)]) { item in
            MapAnnotation(coordinate: item.coordinate) {
                VStack {
                    Image(systemName: "mappin.circle.fill")
                        .font(.title)
                        .foregroundColor(.red)
                    Text(item.title)
                        .font(.caption)
                        .bold()
                }
            }
        }
        .onAppear {
            setRegion(for: coordinate)
        }
        .navigationTitle(diningHallName)
    }

    private func setRegion(for coordinate: CLLocationCoordinate2D) {
        region = MKCoordinateRegion(
            center: coordinate,
            span: MKCoordinateSpan(latitudeDelta: 0.005, longitudeDelta: 0.005)
        )
    }
}

struct MapPinItem: Identifiable {
    let id = UUID()
    let coordinate: CLLocationCoordinate2D
    let title: String
}
