
import SwiftUI

struct ProfileView: View {
    @EnvironmentObject var authVM: AuthViewModel
    
    @State private var fullName = ""
    @State private var asuId = ""
    @State private var email = ""
    @State private var isVeg = false
    @State private var isVegan = false
    @State private var isGF = false
    
    var body: some View {
        Form {
           
            Section("User Info") {
                TextField("Name", text: $fullName)
                TextField("ASU ID", text: $asuId)
                TextField("Email", text: $email)
            }
            
         
            Section("Dietary Preferences") {
                Toggle("Vegetarian", isOn: $isVeg)
                Toggle("Vegan", isOn: $isVegan)
                Toggle("Gluten-Free", isOn: $isGF)
            }
            
            
            Section("Favorites") {
                NavigationLink("View Favorite Dining Halls") {
                    FavoritesView()
                }
            }
            
            
            Button("Save Changes") {
                if let _ = authVM.currentUser {
                    authVM.currentUser?.fullName = fullName
                    authVM.currentUser?.asuId = asuId
                    authVM.currentUser?.email = email
                    authVM.currentUser?.isVegetarian = isVeg
                    authVM.currentUser?.isVegan = isVegan
                    authVM.currentUser?.isGlutenFree = isGF
                }
            }
            .buttonStyle(.borderedProminent)
        }
        .navigationTitle("Profile")
        .onAppear {
            if let user = authVM.currentUser {
                fullName = user.fullName
                asuId = user.asuId
                email = user.email
                isVeg = user.isVegetarian
                isVegan = user.isVegan
                isGF = user.isGlutenFree
            }
        }
    }
}
