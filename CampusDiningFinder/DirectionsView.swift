import SwiftUI
import MapKit

struct DirectionsView: View {
    let hallName: String
    let coordinate: CLLocationCoordinate2D

    var body: some View {
        VStack(spacing: 20) {
            Image(systemName: "figure.walk.circle.fill")
                .font(.system(size: 70))
                .foregroundColor(.blue)

            Text("Directions to \(hallName)")
                .font(.title3)
                .multilineTextAlignment(.center)
                .padding(.horizontal)

            Button(action: openInMaps) {
                Text("Open in Apple Maps")
                    .font(.headline)
                    .foregroundColor(.white)
                    .padding()
                    .frame(maxWidth: 250)
                    .background(Color.blue)
                    .cornerRadius(12)
            }
        }
        .padding()
        .navigationTitle(hallName)
    }

    private func openInMaps() {
        let placemark = MKPlacemark(coordinate: coordinate)
        let mapItem = MKMapItem(placemark: placemark)
        mapItem.name = hallName
        mapItem.openInMaps(launchOptions: [
            MKLaunchOptionsDirectionsModeKey: MKLaunchOptionsDirectionsModeWalking
        ])
    }
}
