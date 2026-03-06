import SwiftUI

struct DoctorLogoutView: View {
    
    @Binding var path: NavigationPath
    @Environment(\.dismiss) var dismiss
    
    @State private var showLogoutAlert = false
    
    let teal = Color(red: 0/255, green: 191/255, blue: 166/255)
    
    var body: some View {
        VStack(spacing: 25) {
            
            // MARK: - Header
            HStack {
                Button(action: { dismiss() }) {
                    HStack(spacing: 6) {
                        Image(systemName: "chevron.left")
                            .foregroundColor(teal)
                        Text("Back")
                            .foregroundColor(teal)
                    }
                }
                Spacer()
            }
            .padding()
            
            Text("Logout")
                .font(.largeTitle.bold())
                .padding(.top, 10)
            
            Text("Are you sure you want to logout from your doctor account?")
                .font(.subheadline)
                .foregroundColor(.gray)
                .multilineTextAlignment(.center)
                .padding(.horizontal)
            
            Spacer()
            
            // MARK: - Logout Button
            Button(action: {
                showLogoutAlert = true      // Show Alert
            }) {
                Text("Logout")
                    .font(.headline)
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(teal)
                    .cornerRadius(25)
                    .padding(.horizontal)
            }
            
            Spacer()
        }
        .alert("Confirm Logout", isPresented: $showLogoutAlert) {
            Button("Cancel", role: .cancel) {}
            Button("Logout", role: .destructive) {
                path.removeLast(path.count)   // Clear navigation
                path.append(AppRoute.login)   // Go to Login Page
            }
        } message: {
            Text("Do you really want to logout? You will be returned to the login screen.")
        }
    }
}

