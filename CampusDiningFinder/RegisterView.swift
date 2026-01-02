import SwiftUI

struct RegisterView: View {
    @EnvironmentObject var authVM: AuthViewModel
    
    @State private var fullName = ""
    @State private var asuId = ""
    @State private var email = ""
    @State private var password = ""
    
    @State private var goToVerify = false
    
    var body: some View {
        VStack(spacing: 16) {
            Text("Create Account")
                .font(.largeTitle)
                .bold()
            
            TextField("Full Name", text: $fullName)
                .textFieldStyle(.roundedBorder)
            
            TextField("ASU ID", text: $asuId)
                .textFieldStyle(.roundedBorder)
            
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
            }
            
            Button {
                authVM.register(
                    fullName: fullName,
                    asuId: asuId,
                    email: email,
                    password: password
                ) { success in
                    if success {
                        goToVerify = true    
                    }
                }
            } label: {
                if authVM.isLoading {
                    ProgressView()
                } else {
                    Text("Register")
                }
            }
            .buttonStyle(.borderedProminent)
            .padding(.top, 8)
            
            NavigationLink("Already have an account? Login", destination: LoginView())
                .font(.footnote)
                .padding(.top, 4)
            
            
            NavigationLink("", isActive: $goToVerify) {
                VerifyView()
            }
            .hidden()
            
        }
        .padding()
        .navigationTitle("Campus Dining Finder")
    }
}
