import SwiftUI

struct ResetPasswordView: View {
    @Binding var path: NavigationPath
    
    @Environment(\.dismiss) var dismiss
    
    // Teal green color (#00BFA6)
    let teal = Color(red: 0/255, green: 191/255, blue: 166/255)
    
    @State private var username = ""
    @State private var newPassword = ""
    @State private var confirmPassword = ""
   
    
    var body: some View {
        ZStack {
            
            // MARK: - BACKGROUND (White → Teal Green)
            LinearGradient(colors: [.white, teal.opacity(0.15)],
                           startPoint: .top,
                           endPoint: .bottom)
                .ignoresSafeArea()
            
            VStack {
                
                // MARK: - HEADER
                VStack(spacing: 12) {
                    Image(systemName: "lock.circle.fill")
                        .font(.system(size: 60))
                        .foregroundColor(teal)
                        .padding(.top, 40)
                    
                    Text("Reset Password")
                        .font(.title2.bold())
                        .foregroundColor(.black)
                    
                    Text("Enter your username and create a new password")
                        .font(.subheadline)
                        .foregroundColor(.gray)
                        .multilineTextAlignment(.center)
                }
                .padding(.top, 30)
                
                Spacer()
                
                // MARK: - WHITE FORM CARD
                VStack(alignment: .leading, spacing: 20) {
                    
                    Text("Reset Password")
                        .font(.headline)
                        .foregroundColor(.black)
                    
                    Text("Enter your registered username")
                        .font(.subheadline)
                        .foregroundColor(.gray)
                    
                    
                    // USERNAME
                    VStack(alignment: .leading, spacing: 6) {
                        Text("Username")
                            .foregroundColor(.gray)
                            .font(.footnote)
                        
                        TextField("Enter your username", text: $username)
                            .padding()
                            .background(Color(.systemGray6))
                            .cornerRadius(10)
                    }
                    
                    // NEW PASSWORD
                    VStack(alignment: .leading, spacing: 6) {
                        Text("New Password")
                            .foregroundColor(.gray)
                            .font(.footnote)
                        
                        SecureField("Enter new password", text: $newPassword)
                            .padding()
                            .background(Color(.systemGray6))
                            .cornerRadius(10)
                    }
                    
                    // CONFIRM PASSWORD
                    VStack(alignment: .leading, spacing: 6) {
                        Text("Confirm Password")
                            .foregroundColor(.gray)
                            .font(.footnote)
                        
                        SecureField("Confirm password", text: $confirmPassword)
                            .padding()
                            .background(Color(.systemGray6))
                            .cornerRadius(10)
                    }
                    
                    // RESET BUTTON
                    Button(action: {
                        path.append(AppRoute .login)
                        // Add reset logic here
                    }) {
                        Text("Reset Password")
                            .fontWeight(.semibold)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(teal)
                            .foregroundColor(.white)
                            .cornerRadius(25)
                    }
                    .padding(.top, 10)
                    
                    // BACK TO LOGIN
                    HStack {
                        Text("Remember your password?")
                            .foregroundColor(.gray)
                        Button("Login") {
                            dismiss()
                        }
                        .foregroundColor(teal)
                    }
                    .padding(.top, 5)
                    
                }
                .padding(25)
                .background(Color.white)
                .cornerRadius(25)
                .shadow(color: .black.opacity(0.08), radius: 8, x: 0, y: 4)
                .padding(.horizontal)
                
                Spacer()
            }
        }
    }
}

//#Preview {
//    ResetPasswordView()
//}
//
