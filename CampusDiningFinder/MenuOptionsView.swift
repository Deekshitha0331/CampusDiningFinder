import SwiftUI

struct MenuOptionsView: View {
    @ObservedObject var viewModel: MenuViewModel
    @Environment(\.managedObjectContext) private var context
    
    var body: some View {
        Group {
            if viewModel.isLoading {
                ProgressView("Loading menu…")
            } else if let error = viewModel.errorMessage {
                Text("Error:\n\(error)")
                    .foregroundColor(.red)
                    .multilineTextAlignment(.center)
                    .padding()
            } else {
                List {
                    ForEach(MealTime.allCases, id: \.self) { time in
                        if let items = viewModel.groupedByMealTime[time], !items.isEmpty {
                            Section(time.displayName) {
                                ForEach(items) { item in
                                    Button {
                                        saveMealRecord(for: item)
                                    } label: {
                                        Text(item.name)
                                    }
                                }
                            }
                        }
                    }
                }
                .navigationTitle("Menu Options")
            }
        }
    }
    
    func saveMealRecord(for item: MenuItem) {
        let record = MealRecord(context: context)
        record.id = UUID()
        record.mealName = item.name
        record.mealTime = item.mealTime.rawValue
        record.hallName = viewModel.hall.name
        record.timestamp = Date()

        do {
            try context.save()
            print("Saved meal: \(item.name)")
        } catch {
            print("Error saving meal: \(error.localizedDescription)")
        }
    }
}
