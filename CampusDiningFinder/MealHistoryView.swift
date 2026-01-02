
import SwiftUI
import CoreData

struct MealHistoryView: View {
    
    @FetchRequest(
        entity: MealRecord.entity(),
        sortDescriptors: [NSSortDescriptor(key: "timestamp", ascending: false)]
    ) var meals: FetchedResults<MealRecord>
    
    var body: some View {
        List {
            if meals.isEmpty {
                Text("No meals saved yet.")
                    .foregroundColor(.gray)
                    .italic()
                    .padding()
            } else {
                ForEach(meals) { meal in
                    VStack(alignment: .leading, spacing: 4) {
                        Text(meal.mealName ?? "Unknown Meal")
                            .font(.headline)
                        
                        Text("Hall: \(meal.hallName ?? "Unknown")")
                            .font(.subheadline)
                        
                        Text("Time: \(meal.mealTime ?? "")")
                            .font(.subheadline)
                        
                        if let date = meal.timestamp {
                            Text("Date: \(formatted(date))")
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                    }
                }
            }
        }
        .navigationTitle("Meal History")
    }
    
    private func formatted(_ date: Date) -> String {
        let f = DateFormatter()
        f.dateStyle = .medium
        f.timeStyle = .short
        return f.string(from: date)
    }
}
