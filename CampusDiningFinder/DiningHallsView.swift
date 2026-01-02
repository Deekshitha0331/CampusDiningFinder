import SwiftUI

struct DiningHallsView: View {
    @EnvironmentObject var vm: DiningHallsViewModel

    var body: some View {
        Group {
            if vm.isLoading {
                ProgressView("Loading dining halls…")
            }
            else if let error = vm.errorMessage {
                Text("Error:\n\(error)")
                    .foregroundColor(.red)
                    .multilineTextAlignment(.center)
                    .padding()
            }
            else {
                List(vm.halls) { hall in
                    NavigationLink(hall.name) {
                        DiningHallDetailView(hall: hall)
                    }
                }
                .navigationTitle("Dining Halls")
            }
        }
    }
}
