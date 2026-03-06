import SwiftUI

// MARK: - User Role Enum
enum UserRole: String, CaseIterable {
    case patient = "Patient"
    case doctor = "Doctor"
}

// MARK: - Login View
struct LoginView: View {
    
   
    
    @State private var selectedRole: UserRole = .patient
    @State private var email: String = "jkjk"
    @State private var password: String = "jhkjh"
    @State private var isPasswordVisible: Bool = false
    @State private var errorMessage: String? = nil
    
    @AppStorage("isPatienLoggedIn") var isPatienLoggedIn = false
    
    @Binding var path: NavigationPath
    
    let teal = Color(red: 0/255, green: 191/255, blue: 166/255)   // #00BFA6
    
    var body: some View {
        ZStack {
            backgroundView
            mainContent
        }
        .navigationBarBackButtonHidden(true)
    }
    
    // MARK: - Background
    private var backgroundView: some View {
        LinearGradient(colors: [.white, teal.opacity(0.15)],
                       startPoint: .top,
                       endPoint: .bottom)
            .ignoresSafeArea()
    }
    
    // MARK: - Main Content
    private var mainContent: some View {
        VStack(spacing: 20) {
            Spacer().frame(height: 24)
            
            headerSection
            roleToggleSection
            roleInfoText
            fieldsSection
            errorSection
            loginButtonSection
            footerSection
            
            Spacer()
        }
    }
    
    // MARK: - Header
    private var headerSection: some View {
        VStack(spacing: 6) {
            Text("PregCare Login")
                .font(.system(size: 30, weight: .bold))
                .foregroundColor(teal)
            
            Text("Login as Doctor or Patient to continue")
                .font(.system(size: 14))
                .foregroundColor(.gray)
                .multilineTextAlignment(.center)
                .padding(.horizontal, 32)
        }
    }
    
    // MARK: - Role Toggle
    private var roleToggleSection: some View {
        HStack(spacing: 0) {
            ForEach(UserRole.allCases, id: \.self) { role in
                Button {
                    withAnimation(.easeInOut) { selectedRole = role }
                } label: {
                    Text(role.rawValue)
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundColor(selectedRole == role ? .white : teal)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 10)
                        .background(
                            Group {
                                if selectedRole == role {
                                    RoundedRectangle(cornerRadius: 16)
                                        .fill(teal)
                                } else {
                                    Color.clear
                                }
                            }
                        )
                }
                .buttonStyle(.plain)
            }
        }
        .padding(4)
        .background(
            RoundedRectangle(cornerRadius: 18)
                .fill(Color.white)
        )
        .overlay(
            RoundedRectangle(cornerRadius: 18)
                .stroke(teal.opacity(0.35), lineWidth: 1)
        )
        .padding(.horizontal, 24)
    }
    
    // MARK: - Role Info Text
    private var roleInfoText: some View {
        Text(
            selectedRole == .doctor
            ? "Doctor can monitor patients, view reports and check BP/HB trends."
            : "Patient can track pregnancy health, diet, anemia & BP awareness."
        )
        .font(.system(size: 13))
        .foregroundColor(.gray)
        .multilineTextAlignment(.center)
        .padding(.horizontal, 28)
    }
    
    // MARK: - Input Fields
    private var fieldsSection: some View {
        VStack(spacing: 16) {
            IconTextField(
                iconName: "person.circle.fill",
                placeholder: "Email or Username",
                text: $email,
                keyboardType: .emailAddress,
                themeColor: teal
            )
            
            IconSecureField(
                iconName: "lock.fill",
                placeholder: "Password",
                text: $password,
                isPasswordVisible: $isPasswordVisible,
                themeColor: teal
            )
        }
        .padding(.horizontal, 40)
        .padding(.top, 20)
    }
    
    // MARK: - Error
    private var errorSection: some View {
        Group {
            if let msg = errorMessage {
                Text(msg)
                    .font(.system(size: 13))
                    .foregroundColor(.red)
                    .padding(.horizontal, 24)
            }
        }
    }
    
    // MARK: - Login Button
    private var loginButtonSection: some View {
        Button(action: handleLogin) {
            Text("Login as \(selectedRole.rawValue)")
                .font(.system(size: 17, weight: .semibold))
                .foregroundColor(.white)
                .frame(maxWidth: .infinity)
                .padding()
                .background(teal)
                .cornerRadius(16)
                .shadow(color: teal.opacity(0.35), radius: 6, x: 0, y: 3)
        }
        .padding(.horizontal, 24)
        .padding(.top, 4)
    }
    
    // MARK: - Footer (Forgot + Signup)
    private var footerSection: some View {
        HStack {
            Button("Forgot password?") {
                path.append(AppRoute .resetpassword)
                // TODO: Add reset password navigation, if you want
            }
            .font(.system(size: 14, weight: .medium))
            .foregroundColor(teal)
            
            Spacer()
            
            Button("Sign up") {
                path.append(AppRoute.signup)
            }
            .font(.system(size: 14, weight: .medium))
            .foregroundColor(teal)
        }
        .padding(.horizontal, 24)
    }
    
    // MARK: - Logic
    private func handleLogin() {
        errorMessage = nil
        
        guard !email.trimmingCharacters(in: .whitespaces).isEmpty,
              !password.isEmpty else {
            errorMessage = "Please enter both username and password."
            return
        }
        
        if selectedRole == .doctor {
            // Navigate to Doctor dashboard
            path.append(AppRoute.doctorLogin)
        } else {
            // Navigate to Patient home/details
            isPatienLoggedIn = true
            path.append(AppRoute.patdetails)
        }
    }
}


// ============================================================
//  CUSTOM TEXTFIELD WITH ICON
// ============================================================

struct IconTextField: View {
    let iconName: String
    let placeholder: String
    @Binding var text: String
    var keyboardType: UIKeyboardType = .default
    let themeColor: Color
    
    @FocusState private var isFocused: Bool
    
    var body: some View {
        HStack(spacing: 10) {
            Image(systemName: iconName)
                .foregroundColor(themeColor)
                .font(.system(size: 18))
                .frame(width: 22)
            
            TextField(placeholder, text: $text)
                .focused($isFocused)
                .keyboardType(keyboardType)
                .autocapitalization(.none)
                .disableAutocorrection(true)
        }
        .padding(.horizontal, 14)
        .padding(.vertical, 12)
        .background(Color.white)
        .cornerRadius(16)
        .shadow(color: .black.opacity(0.08), radius: 6, x: 0, y: 4)
    }
}


// ============================================================
//  CUSTOM SECURE FIELD WITH ICON
// ============================================================

struct IconSecureField: View {
    let iconName: String
    let placeholder: String
    @Binding var text: String
    @Binding var isPasswordVisible: Bool
    let themeColor: Color
    
    @FocusState private var isFocused: Bool
    
    var body: some View {
        HStack(spacing: 10) {
            Image(systemName: iconName)
                .foregroundColor(themeColor)
                .font(.system(size: 18))
                .frame(width: 22)
            
            Group {
                if isPasswordVisible {
                    TextField(placeholder, text: $text)
                } else {
                    SecureField(placeholder, text: $text)
                }
            }
            .focused($isFocused)
            .autocapitalization(.none)
            .disableAutocorrection(true)
            
            Button(action: {
                isPasswordVisible.toggle()
            }) {
                Image(systemName: isPasswordVisible ? "eye.slash.fill" : "eye.fill")
                    .foregroundColor(.gray)
            }
        }
        .padding(.horizontal, 14)
        .padding(.vertical, 12)
        .background(Color.white)
        .cornerRadius(16)
        .shadow(color: .black.opacity(0.08), radius: 6, x: 0, y: 4)
    }
}


//// MARK: - Preview
//
//#Preview {
//    LoginView(path: .constant(NavigationPath()))
//}

