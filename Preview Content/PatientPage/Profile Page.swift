import SwiftUI

struct PatientProfileView: View {
    
    @Binding var path: NavigationPath
    @Environment(\.dismiss) var dismiss

    // App primary color
    let teal = Color(red: 0/255, green: 191/255, blue: 166/255)

    // Alerts
    @State private var showLogoutAlert = false
    @State private var showDeleteAlert = false

    var body: some View {
        VStack(spacing: 0) {

            // MARK: - HEADER
            VStack(alignment: .leading, spacing: 6) {

                HStack {
                    Button(action: { dismiss() }) {
                        Image(systemName: "chevron.left")
                            .foregroundColor(.white)
                    }
                    Spacer()
                }

                Text("Profile")
                    .font(.title2.bold())
                    .foregroundColor(.white)

                Text("Manage your account")
                    .foregroundColor(.white.opacity(0.8))
                    .font(.subheadline)

            }
            .padding()
            .background(teal)
            .cornerRadius(20)
            .padding(.horizontal)
            .padding(.top, 10)

            // MARK: - CONTENT
            ScrollView(showsIndicators: false) {
                VStack(spacing: 25) {

                    // PROFILE CARD
                    VStack(spacing: 12) {
                        Circle()
                            .fill(teal.opacity(0.15))
                            .frame(width: 85, height: 85)
                            .overlay(
                                Text("S")
                                    .font(.largeTitle.bold())
                                    .foregroundColor(teal)
                            )

                        Text("Sarah Johnson")
                            .font(.title3.bold())

                        Text("Patient since Jan 2025")
                            .font(.subheadline)
                            .foregroundColor(.gray)

                        VStack(alignment: .leading, spacing: 12) {
                            profileDetailRow(icon: "envelope.fill", text: "sarah.johnson@email.com")
                            profileDetailRow(icon: "phone.fill", text: "+1 234 567 8900")
                            profileDetailRow(icon: "calendar", text: "28 years")
                        }
                        .padding(.top)
                    }
                    .padding()
                    .background(Color.white)
                    .cornerRadius(20)
                    .shadow(color: .black.opacity(0.07), radius: 6)
                    .padding(.horizontal)

                    // SETTINGS
                    VStack(spacing: 16) {

                        // EDIT PROFILE
                        Button {
                            path.append(AppRoute.editprofile)
                        } label: {
                            settingsRow(icon: "pencil", title: "Edit Profile", color: teal)
                        }

                        // NOTIFICATIONS
                        Button { } label: {
                            settingsRow(icon: "bell.fill", title: "Notifications", color: teal)
                        }

                        // LOGOUT
                        Button {
                            showLogoutAlert = true
                        } label: {
                            settingsRow(icon: "rectangle.portrait.and.arrow.right",
                                        title: "Logout",
                                        color: .red)
                        }
                        .alert("Logout", isPresented: $showLogoutAlert) {
                            Button("Cancel", role: .cancel) {}
                            Button("Logout", role: .destructive) {
                                logout()
                            }
                        } message: {
                            Text("Are you sure you want to logout?")
                        }

                        // DELETE ACCOUNT
                        Button {
                            showDeleteAlert = true
                        } label: {
                            settingsRow(icon: "trash.fill",
                                        title: "Delete Account",
                                        color: .red,
                                        bgColor: .white)
                        }
                        .alert("Delete Account", isPresented: $showDeleteAlert) {
                            Button("Cancel", role: .cancel) {}
                            Button("Delete", role: .destructive) {
                                deleteAccount()
                            }
                        } message: {
                            Text("This action will permanently delete your account. This cannot be undone.")
                        }
                    }
                    .padding(.horizontal)
                }
                .padding(.bottom, 30)
            }
        }
        .background(
            LinearGradient(colors: [.white, teal.opacity(0.10)],
                           startPoint: .top,
                           endPoint: .bottom)
                .ignoresSafeArea()
        )
    }

    // MARK: - FUNCTIONS

    func logout() {
        path.removeLast(path.count)
        path.append(AppRoute.login)
    }

    func deleteAccount() {
        // 👉 Call DELETE API here (optional)
        // Example: deleteAccountAPI(userId)

        path.removeLast(path.count)
        path.append(AppRoute.login)
    }

    // MARK: - COMPONENTS

    func profileDetailRow(icon: String, text: String) -> some View {
        HStack {
            Image(systemName: icon)
                .foregroundColor(teal)
            Text(text)
                .font(.subheadline)
        }
    }

    func settingsRow(
        icon: String,
        title: String,
        color: Color,
        bgColor: Color = .white
    ) -> some View {
        HStack {
            Image(systemName: icon)
                .foregroundColor(color)
                .frame(width: 30)

            Text(title)
                .foregroundColor(color)
                .font(.subheadline)

            Spacer()

            Image(systemName: "chevron.right")
                .foregroundColor(.gray)
        }
        .padding()
        .background(bgColor)
        .cornerRadius(12)
        .shadow(color: .black.opacity(0.05), radius: 4)
    }
}
//
//#Preview {
//    NavigationStack {
//        PatientProfileView(path: .constant(NavigationPath()))
//    }
//}
