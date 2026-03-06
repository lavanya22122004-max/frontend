import SwiftUI

struct PatientDetailsView: View {
    
    @Environment(\.dismiss) var dismiss
         // FORM STATES
    @State private var name = ""
    @State private var age = ""
    @State private var bloodGroup = ""
    @State private var contact = ""
    @State private var height = ""
    @State private var weight = ""
    @State private var bmi = ""
    
    @Binding var path: NavigationPath
    
    // TEAL COLOR4
    let teal = Color(red: 0/255, green: 191/255, blue: 166/255)
    
    var body: some View {
        ZStack {
            
            // BACKGROUND
            LinearGradient(colors: [.white, teal.opacity(0.12)],
                           startPoint: .top,
                           endPoint: .bottom)
                .ignoresSafeArea()
            
            ScrollView(showsIndicators: false) {
                VStack(spacing: 25) {
                    
                    // HEADER
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Patient Details")
                            .font(.largeTitle.bold())
                            .foregroundColor(.white)
                        
                        Text("Fill the details below")
                            .foregroundColor(.white.opacity(0.8))
                            .font(.subheadline)
                    }
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(teal)
                    .cornerRadius(22)
                    .padding(.horizontal)
                    .padding(.top, 10)
                    
                    
                    // FORM
                    VStack(spacing: 18) {
                        
                        detailField(icon: "person.fill", placeholder: "Name*", text: $name)
                        detailField(icon: "calendar", placeholder: "Age*", text: $age)
                        detailField(icon: "drop.fill", placeholder: "Blood Group*", text: $bloodGroup)
                        detailField(icon: "phone.fill", placeholder: "Contact*", text: $contact)
                        detailField(icon: "ruler", placeholder: "Height (cm)*", text: $height)
                        detailField(icon: "scalemass.fill", placeholder: "Weight (kg)*", text: $weight)
                        
                        
                    }
                    .padding()
                    .background(Color.white)
                    .cornerRadius(18)
                    .shadow(color: .black.opacity(0.06), radius: 8, x: 0, y: 3)
                    .padding(.horizontal)
                    
                    
                    // SAVE BUTTON
                    Button(action: {
                        print("Details saved")
                        path.append(AppRoute.patdashboard)
                    }) {
                        Text("Save Details")
                            .foregroundColor(.white)
                            .font(.headline)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(teal)
                            .cornerRadius(12)
                    }
                    .padding(.horizontal, 40)
                    .padding(.bottom, 20)
                }
            }
        }
    }
}

// =======================================================
// MARK: - CUSTOM FIELD COMPONENT
// =======================================================

struct detailField: View {
    
    let icon: String
    let placeholder: String
    @Binding var text: String
    let teal = Color(red: 0/255, green: 191/255, blue: 166/255)
    
    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: icon)
                .foregroundColor(teal)
                .font(.title3)
                .frame(width: 30)
            
            TextField(placeholder, text: $text)
                .padding(.vertical, 10)
        }
        .padding(.horizontal)
        .frame(height: 50)
        .background(Color(.systemGray6))
        .cornerRadius(12)
    }
}

// ===============

