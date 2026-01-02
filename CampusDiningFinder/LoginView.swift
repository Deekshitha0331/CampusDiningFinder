import SwiftUI

struct LoginView: View {
    @EnvironmentObject var authVM: AuthViewModel
    
    @State private var email = ""
    @State private var password = ""
    
    var body: some View {
        VStack(spacing: 16) {
            Text("Login")
                .font(.largeTitle)
                .bold()
            
            TextField("Email", text: $email)
                .autocapitalization(.none)
                .keyboardType(.emailAddress)
                .textFieldStyle(.roundedBorder)
            
            SecureField("Password", text: $password)
                .textFieldStyle(.roundedBorder)
            
            if let error = authVM.authError {
                Text(error)
                    .foregroundColor(.red)
                    .font(.footnote)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal)
            }
            
            Button {
                authVM.login(email: email, password: password) { success in
                    
                }
            } label: {
                if authVM.isLoading {
                    ProgressView()
                } else {
                    Text("Login")
                }
            }
            .buttonStyle(.borderedProminent)
            .padding(.top, 8)
            
            Text("Forgot Password?")
                .font(.footnote)
                .foregroundColor(.blue)
                .padding(.top, 4)
            
            NavigationLink("Don’t have an account? Register", destination: RegisterView())
                .font(.footnote)
                .padding(.top, 4)
        }
        .padding()
        .navigationTitle("Campus Dining Finder")
    }
}
