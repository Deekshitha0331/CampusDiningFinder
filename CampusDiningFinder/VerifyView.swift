import SwiftUI

struct VerifyView: View {
    @EnvironmentObject var authVM: AuthViewModel
    @State private var isChecking = false
    @State private var showDashboard = false
    
    var body: some View {
        VStack(spacing: 20) {
            Text("Verify Your Email")
                .font(.title2)
                .bold()
            
            Text("We sent a verification link to your email address.")
                .multilineTextAlignment(.center)
                .foregroundColor(.gray)
                .padding(.horizontal)
            
            if let email = authVM.currentUser?.email {
                Text(email)
                    .font(.headline)
                    .padding(.bottom, 10)
            }
            
            if let error = authVM.authError {
                Text(error)
                    .foregroundColor(.red)
                    .font(.footnote)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal)
            }
            
            Button {
                openMail()
            } label: {
                Text("Open Mail App")
            }
            
            Button {
                checkVerification()
            } label: {
                if isChecking {
                    ProgressView()
                } else {
                    Text("I Have Verified My Email")
                }
            }
            .buttonStyle(.borderedProminent)
            .padding(.top, 8)
            
          
        }
        .padding()
    }
    
    private func openMail() {
        if let url = URL(string: "message://") {
            UIApplication.shared.open(url)
        }
    }
    
    private func checkVerification() {
        isChecking = true
        authVM.reloadVerificationStatus { success in
            isChecking = false
            
        }
    }
}
