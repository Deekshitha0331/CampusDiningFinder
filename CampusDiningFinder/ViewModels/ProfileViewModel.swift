
import Foundation

@MainActor
class ProfileViewModel: ObservableObject {
    @Published var user: User
    
    init(user: User) {
        self.user = user
    }
    
    func update(fullName: String, asuId: String, email: String,
                isVeg: Bool, isVegan: Bool, isGF: Bool) {
        
        user.fullName = fullName
        user.asuId = asuId
        user.email = email
        user.isVegetarian = isVeg
        user.isVegan = isVegan
        user.isGlutenFree = isGF
    }
}
