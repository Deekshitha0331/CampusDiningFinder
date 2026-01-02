import Foundation
import FirebaseAuth

struct AppUser: Codable {
    let uid: String
    var fullName: String
    var asuId: String
    var email: String
    var isVegetarian: Bool
    var isVegan: Bool
    var isGlutenFree: Bool
}

@MainActor
class AuthViewModel: ObservableObject {
    @Published var currentUser: AppUser?
    @Published var isAuthenticated: Bool = false
    @Published var authError: String?
    @Published var isLoading: Bool = false

    private let profileKeyPrefix = "userProfile-"
    
    func register(fullName: String,
                  asuId: String,
                  email: String,
                  password: String,
                  completion: @escaping (Bool) -> Void) {
        authError = nil
        isLoading = true
        
        Auth.auth().createUser(withEmail: email, password: password) { [weak self] result, error in
            Task { @MainActor in
                guard let self = self else { return }
                self.isLoading = false
                
                if let error = error {
                    self.authError = error.localizedDescription
                    completion(false)
                    return
                }
                
                guard let user = result?.user else {
                    self.authError = "Registration failed."
                    completion(false)
                    return
                }
                
                // Send verification email
                user.sendEmailVerification { sendError in
                    Task { @MainActor in
                        if let sendError = sendError {
                            self.authError = "Could not send verification email: \(sendError.localizedDescription)"
                        }
                    }
                }
                
                let profile = AppUser(
                    uid: user.uid,
                    fullName: fullName,
                    asuId: asuId,
                    email: email,
                    isVegetarian: false,
                    isVegan: false,
                    isGlutenFree: false
                )
                
                self.currentUser = profile
                self.saveProfile(profile)
                self.isAuthenticated = false      // NOT authenticated until email verified
                completion(true)
            }
        }
    }

    
    func login(email: String,
               password: String,
               completion: @escaping (Bool) -> Void) {
        authError = nil
        isLoading = true
        
        Auth.auth().signIn(withEmail: email, password: password) { [weak self] result, error in
            Task { @MainActor in
                guard let self = self else { return }
                self.isLoading = false
                
                if let error = error {
                    self.authError = error.localizedDescription
                    completion(false)
                    return
                }
                
                guard let user = result?.user else {
                    self.authError = "Login failed."
                    completion(false)
                    return
                }
                
                // Require email verification
                if !user.isEmailVerified {
                    self.authError = "Please verify your email before logging in."
                    try? Auth.auth().signOut()
                    self.isAuthenticated = false
                    completion(false)
                    return
                }
                
                // Load saved profile if exists
                if let profile = self.loadProfile(for: user.uid) {
                    self.currentUser = profile
                } else {
                    self.currentUser = AppUser(
                        uid: user.uid,
                        fullName: "",
                        asuId: "",
                        email: user.email ?? email,
                        isVegetarian: false,
                        isVegan: false,
                        isGlutenFree: false
                    )
                }
                
                self.isAuthenticated = true
                completion(true)
            }
        }
    }
    
    func reloadVerificationStatus(completion: @escaping (Bool) -> Void) {
        authError = nil
        
        guard let user = Auth.auth().currentUser else {
            authError = "No logged-in user."
            completion(false)
            return
        }
        
        user.reload { [weak self] error in
            Task { @MainActor in
                guard let self = self else { return }
                
                if let error = error {
                    self.authError = error.localizedDescription
                    completion(false)
                    return
                }
                
                if user.isEmailVerified {
                    self.isAuthenticated = true
                    completion(true)
                } else {
                    self.authError = "Email not verified yet. Please check your inbox."
                    completion(false)
                }
            }
        }
    }

    
    func updateProfile(fullName: String,
                       asuId: String,
                       email: String,
                       isVeg: Bool,
                       isVegan: Bool,
                       isGF: Bool) {
        guard var user = currentUser else { return }
        user.fullName = fullName
        user.asuId = asuId
        user.email = email
        user.isVegetarian = isVeg
        user.isVegan = isVegan
        user.isGlutenFree = isGF
        currentUser = user
        saveProfile(user)
    }

    
    func logout() {
        try? Auth.auth().signOut()
        currentUser = nil
        isAuthenticated = false
        authError = nil
    }

    
    private func saveProfile(_ user: AppUser) {
        if let data = try? JSONEncoder().encode(user) {
            UserDefaults.standard.set(data, forKey: profileKeyPrefix + user.uid)
        }
    }
    
    private func loadProfile(for uid: String) -> AppUser? {
        guard let data = UserDefaults.standard.data(forKey: profileKeyPrefix + uid),
              let user = try? JSONDecoder().decode(AppUser.self, from: data) else {
            return nil
        }
        return user
    }
}
