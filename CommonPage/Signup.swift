import SwiftUI

struct CreateAccountScreen: View {
    
    @State private var selectedRole = "Patient"
    @State private var fullName = ""
    @State private var email = ""
    @State private var phone = ""
    @State private var username = ""
    @State private var password = ""
    @State private var confirmPassword = ""
    
    
    @Binding var path: NavigationPath
    
    var body: some View {
        
        ZStack {
            
            // BACKGROUND GREEN
            Color(#colorLiteral(red: 0.0, green: 0.75, blue: 0.65, alpha: 1.0))
                .ignoresSafeArea()
            
            VStack(spacing: 20) {
                
                // TITLE (NO IMAGE)
                Text("Create Account")
                    .font(.title)
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                    .padding(.top, 40)
                
                // WHITE CARD
                VStack(alignment: .leading, spacing: 18) {
                    
                    // PATIENT / DOCTOR TOGGLE
                    HStack {
                        RoleTab(title: "Patient", selected: $selectedRole)
                        RoleTab(title: "Doctor", selected: $selectedRole)
                    }
                    
                    // FULL NAME FIELD
                    InputField(title: "Full Name",
                               placeholder: "Enter your full name",
                               text: $fullName)
                    
                    // EMAIL FIELD
                    InputField(title: "Email",
                               placeholder: "Enter your email",
                               text: $email)
                    
                    // PHONE NUMBER FIELD
                    InputField(title: "Phone Number",
                               placeholder: "Enter your phone number",
                               text: $phone)
                    
                    // USERNAME FIELD
//                    InputField(title: "Username",
//                               placeholder: "Choose a username",
//                               text: $username)
//
                    // PASSWORD FIELD
                    InputField(title: "Password",
                               placeholder: "Create a password",
                               text: $password,
                               secure: true)
                    
                    // CONFIRM PASSWORD FIELD
                    InputField(title: "Confirm Password",
                               placeholder: "Confirm your password",
                               text: $confirmPassword,
                               secure: true)
                    
                    // CREATE ACCOUNT BUTTON
                    Button(action: {}) {
                        Text("Create Account")
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color(#colorLiteral(red: 0.0, green: 0.75, blue: 0.65, alpha: 1.0)))
                            .cornerRadius(25)
                    }
                    .padding(.top, 10)
                    
                    // LOGIN (FOOTER)
                    HStack {
                        Text("Already have an account?")
                            .foregroundColor(.gray)
                            .font(.footnote)
                        Button("Login") {}
                            .foregroundColor(Color(#colorLiteral(red: 0.0, green: 0.75, blue: 0.65, alpha: 1.0)))
                            .font(.footnote)
                    }
                }
                .padding(25)
                .background(Color.white)
                .cornerRadius(25)
                .shadow(color: Color.black.opacity(0.15), radius: 15, y: 8)
                .padding(.horizontal, 20)
                
                Spacer()
            }
        }
    }
}


// --------------------------------------------------
// PATIENT / DOCTOR BUTTON
// --------------------------------------------------
struct RoleTab: View {
    var title: String
    @Binding var selected: String
    
    var body: some View {
        Button(action: { selected = title }) {
            Text(title)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 10)
                .background(
                    selected == title ?
                    Color(#colorLiteral(red: 0.0, green: 0.75, blue: 0.65, alpha: 1.0)) :
                    Color(.systemGray5)
                )
                .foregroundColor(selected == title ? .white : .black)
                .cornerRadius(20)
        }
    }
}


// --------------------------------------------------
// TEXT INPUT FIELD COMPONENT
// --------------------------------------------------
struct InputField: View {
    var title: String
    var placeholder: String
    @Binding var text: String
    var secure: Bool = false
    
    var body: some View {
        
        VStack(alignment: .leading, spacing: 5) {
            Text(title)
                .font(.caption)
                .foregroundColor(.gray)
            
            if secure {
                SecureField(placeholder, text: $text)
                    .padding()
                    .background(Color(.systemGray6))
                    .cornerRadius(10)
            } else {
                TextField(placeholder, text: $text)
                    .padding()
                    .background(Color(.systemGray6))
                    .cornerRadius(10)
            }
        }
    }
}

