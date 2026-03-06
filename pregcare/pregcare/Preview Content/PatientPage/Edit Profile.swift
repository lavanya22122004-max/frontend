import SwiftUI

struct EditProfilePage: View {
    @Binding var path:NavigationPath


    
    @Environment(\.dismiss) var dismiss
    
    // Teal Green Color
    let teal = Color(red: 0/255, green: 191/255, blue: 166/255)
    
    // Profile States
    @State private var fullName = "Sarah Johnson"
    @State private var email = "sarah.johnson@email.com"
    @State private var phone = "+1 234 567 8900"
    @State private var age = "28"
    @State private var height = "165"
    @State private var weight = "68"
    
    @State private var bloodType = "Select blood type"
    @State private var showBloodDropdown = false
    
    let bloodTypes = ["A+", "A−", "B+", "B−", "O+", "O−", "AB+", "AB−"]
    
    var body: some View {
//        NavigationStack {
            ScrollView(showsIndicators: false) {
                VStack(spacing: 25) {
                    
                    // MARK: - HEADER CARD
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Edit Profile")
                            .font(.title2.bold())
                            .foregroundColor(.white)
                        
                        Text("Update your information")
                            .foregroundColor(.white.opacity(0.9))
                            .font(.subheadline)
                    }
                    .padding()
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(teal)
                    .cornerRadius(18)
                    .padding(.horizontal)
                    .padding(.top)
                    
                    
                    // MARK: - PROFILE IMAGE SECTION
                    VStack(spacing: 10) {
                        Circle()
                            .fill(teal.opacity(0.2))
                            .frame(width: 120, height: 120)
                            .overlay(
                                VStack {
                                    Text("S")
                                        .font(.largeTitle.bold())
                                        .foregroundColor(teal)
                                    
                                    Image(systemName: "camera.fill")
                                        .foregroundColor(.gray)
                                        .padding(.top, 6)
                                }
                            )
                        
                        Text("Tap to change profile picture")
                            .font(.caption)
                            .foregroundColor(.gray)
//                    }
                    
                    
                    // MARK: - PERSONAL INFORMATION CARD
                    infoCard(title: "Personal Information") {
                        inputField(label: "Full Name", text: $fullName)
                        inputField(label: "Email", text: $email)
                        inputField(label: "Phone Number", text: $phone)
                        inputField(label: "Age", text: $age)
                    }
                    
                    
                    // MARK: - HEALTH INFORMATION
                    infoCard(title: "Health Information") {
                        inputField(label: "Height (cm)", text: $height)
                        inputField(label: "Weight (kg)", text: $weight)
                        
                        // BLOOD TYPE DROPDOWN
                        VStack(alignment: .leading, spacing: 6) {
                            Text("Blood Type")
                                .font(.subheadline)
                                .foregroundColor(.black)
                            
                            Button(action: { showBloodDropdown.toggle() }) {
                                HStack {
                                    Text(bloodType)
                                        .foregroundColor(.black)
                                    Spacer()
                                    Image(systemName: "chevron.down")
                                }
                                .padding()
                                .background(Color(.systemGray6))
                                .cornerRadius(10)
                            }
                            
                            if showBloodDropdown {
                                VStack(alignment: .leading, spacing: 0) {
                                    ForEach(bloodTypes, id: \.self) { bt in
                                        Button(action: {
                                            bloodType = bt
                                            showBloodDropdown = false
                                        }) {
                                            Text(bt)
                                                .padding()
                                                .frame(maxWidth: .infinity, alignment: .leading)
                                                .background(Color.white)
                                        }
                                        Divider()
                                    }
                                }
                                .background(Color.white)
                                .cornerRadius(10)
                                .shadow(radius: 3)
                            }
                        }
                    }
                    
                    
                    // MARK: - SAVE BUTTON
                    Button(action: {}) {
                        Text("Save Changes")
                            .foregroundColor(.white)
                            .font(.headline)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(teal)
                            .cornerRadius(12)
                    }
                    .padding(.horizontal)
                    
                    
                    // MARK: - CANCEL BUTTON
                    Button(action: { dismiss() }) {
                        Text("Cancel")
                            .foregroundColor(teal)
                            .font(.headline)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.white)
                            .overlay(
                                RoundedRectangle(cornerRadius: 12)
                                    .stroke(teal, lineWidth: 1.2)
                            )
                    }
                    .padding(.horizontal)
                    .padding(.bottom, 20)
                }
            }
            .background(
                LinearGradient(colors: [.white, teal.opacity(0.06)],
                               startPoint: .top,
                               endPoint: .bottom)
                    .ignoresSafeArea()
            )
            .navigationBarBackButtonHidden(true)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button(action: { dismiss() }) {

                        HStack(spacing: 4) {
                            Image(systemName: "chevron.left")
                                .foregroundColor(teal)
                            Text("Back")
                                .foregroundColor(teal)
                        }
                    }
                }
            }
        }
    }
    
    
    // MARK: - REUSABLE COMPONENTS
    
    func infoCard<Content: View>(title: String, @ViewBuilder content: () -> Content) -> some View {
        VStack(alignment: .leading, spacing: 16) {
            Text(title)
                .font(.headline)
            
            content()
        }
        .padding()
        .background(Color.white)
        .cornerRadius(15)
        .shadow(color: .black.opacity(0.05), radius: 5)
        .padding(.horizontal)
    }
    
    
    func inputField(label: String, text: Binding<String>) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(label)
                .font(.subheadline)
            
            TextField(label, text: text)
                .padding()
                .background(Color(.systemGray6))
                .cornerRadius(10)
        }
    }
}

//
//#Preview {
//    EditProfilePage()
//}
//
