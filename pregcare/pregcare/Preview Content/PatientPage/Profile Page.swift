import SwiftUI

struct PatientProfileView: View {
    @Binding var path: NavigationPath
    @Environment(\.dismiss) var dismiss

    // TEAL GREEN (Your App Primary Color)
    let teal = Color(red: 0/255, green: 191/255, blue: 166/255)   // #00BFA6

    // Logout alert
    @State private var showLogoutAlert = false

    var body: some View {
        VStack(spacing: 0) {

            // MARK: - HEADER
            VStack(alignment: .leading, spacing: 4) {

                HStack {
                    Button(action: { dismiss() }) {
                        HStack(spacing: 6) {
//                            Image(systemName: "chevron.left")
//                                .foregroundColor(.white)
//                            Text("Back")
//                                .foregroundColor(.white)
                        }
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


            ScrollView(showsIndicators: false) {
                VStack(spacing: 25) {

                    // MARK: - PROFILE CARD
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


                    // MARK: - SETTINGS LIST
                    VStack(spacing: 16) {
                        // EDIT PROFILE as a navigation button:
                        Button(action: {
                            // navigate to edit profile route
                            path.append(AppRoute.editprofile)
                        }) {
                            HStack {
                                Image(systemName: "pencil")
                                    .foregroundColor(teal)
                                    .frame(width: 30)

                                Text("Edit Profile")
                                    .font(.subheadline)
                                    .foregroundColor(.black)

                                Spacer()

                                Image(systemName: "chevron.right")
                                    .foregroundColor(.gray)
                            }
                            .padding()
                            .background(Color.white)
                            .cornerRadius(12)
                            .shadow(color: .black.opacity(0.05), radius: 4)
                        }

                        // other rows (example)
                        
                        profileRow(icon: "bell.fill", title: "Notifications") { /* action */ }

                        // LOGOUT BUTTON (shows alert)
                        Button(action: {
                            showLogoutAlert = true
                        }) {
                            HStack {
                                Image(systemName: "rectangle.portrait.and.arrow.right")
                                    .foregroundColor(.red)
                                    .frame(width: 30)

                                Text("Logout")
                                    .foregroundColor(.red)
                                    .font(.subheadline)

                                Spacer()

                                Image(systemName: "chevron.right")
                                    .foregroundColor(.gray)
                            }
                            .padding()
                            .background(Color.white)
                            .cornerRadius(12)
                            .shadow(color: .black.opacity(0.05), radius: 4)
                        }
                        .alert("Logout", isPresented: $showLogoutAlert) {
                            Button("Cancel", role: .cancel) { }
                            Button("Logout", role: .destructive) {
                                // Clear navigation stack and go to login route (example)
                                path.removeLast(path.count)
                                path.append(AppRoute.login)
                            }
                        } message: {
                            Text("Are you sure you want to logout?")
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

    // MARK: - ROWS

    func profileDetailRow(icon: String, text: String) -> some View {
        HStack {
            Image(systemName: icon)
                .foregroundColor(teal)
            Text(text)
                .font(.subheadline)
        }
    }

    // profileRow with an optional action
    func profileRow(icon: String, title: String, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            HStack {
                Image(systemName: icon)
                    .foregroundColor(teal)
                    .frame(width: 30)

                Text(title)
                    .font(.subheadline)
                    .foregroundColor(.black)

                Spacer()

                Image(systemName: "chevron.right")
                    .foregroundColor(.gray)
            }
            .padding()
            .background(Color.white)
            .cornerRadius(12)
            .shadow(color: .black.opacity(0.05), radius: 4)
        }
        .buttonStyle(PlainButtonStyle())
    }
}
