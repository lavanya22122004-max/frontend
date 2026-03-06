import SwiftUI

struct BPAssessmentPage: View {
    
    @Binding var path: NavigationPath
    @Environment(\.dismiss) var dismiss
    
    // MARK: - States
    @State private var selectedBPRange = "Select BP Range"
    @State private var showDropdown = false
    
    @State private var headache: Bool? = nil
    @State private var swelling: Bool? = nil
    @State private var visionIssues: Bool? = nil
    
    @State private var systolic = ""
    @State private var diastolic = ""
    
    let tealGreen = Color(red: 0/255, green: 191/255, blue: 166/255)
    
    let bpRanges = [
        "< 120 / < 80 (Normal)",
        "120–139 / 80–89 (Prehypertension)",
        "140–159 / 90–99 (Stage 1 Hypertension)",
        "≥ 160 / ≥ 100 (Stage 2 Hypertension)"
    ]
    
    var body: some View {
        
        ScrollView {
            VStack(alignment: .leading, spacing: 28) {
                
                // MARK: BACK BUTTON
                HStack {
                    Button(action: { dismiss() }) {
                        HStack(spacing: 5) {
//                            Image(systemName: "chevron.left")
//                                .font(.headline)
//                                .foregroundColor(tealGreen)
//                            
//                            Text("Home")
//                                .font(.headline)
//                                .foregroundColor(tealGreen)
                        }
                    }
                    Spacer()
                }
                .padding(.horizontal)
                .padding(.top, 12)
                
                // MARK: TITLE
                Text("Blood Pressure Assessment")
                    .font(.title2.bold())
                    .padding(.horizontal)
                
                // MARK: BP DROPDOWN
                VStack(spacing: 0) {
                    Button(action: { showDropdown.toggle() }) {
                        HStack {
                            Text(selectedBPRange)
                                .foregroundColor(.black)
                            
                            Spacer()
                            
                            Image(systemName: showDropdown ? "chevron.up" : "chevron.down")
                                .foregroundColor(.black)
                        }
                        .padding()
                        .background(Color.white)
                        .cornerRadius(12)
                        .shadow(color: .gray.opacity(0.25), radius: 3)
                    }
                    
                    if showDropdown {
                        VStack(spacing: 0) {
                            ForEach(bpRanges, id: \.self) { option in
                                Button(action: {
                                    selectedBPRange = option
                                    showDropdown = false
                                }) {
                                    Text(option)
                                        .padding()
                                        .frame(maxWidth: .infinity, alignment: .leading)
                                        .foregroundColor(.black)
                                }
                                Divider().background(Color.gray.opacity(0.4))
                            }
                        }
                        .background(Color.white)
                        .cornerRadius(12)
                        .shadow(color: .gray.opacity(0.25), radius: 3)
                    }
                }
                .padding(.horizontal)
                
                // MARK: QUESTIONS
                groupTitle("Experiencing severe headache?")
                yesNoRow(binding: $headache)
                
                groupTitle("Any swelling in hands or face?")
                yesNoRow(binding: $swelling)
                
                groupTitle("Any vision issues like blurring or spots?")
                yesNoRow(binding: $visionIssues)
                
                // MARK: SYS + DIA INPUT
                inputField(label: "Systolic (Upper BP Value)", text: $systolic, placeholder: "Enter systolic value")
                inputField(label: "Diastolic (Lower BP Value)", text: $diastolic, placeholder: "Enter diastolic value")
                
                // MARK: NEXT BUTTON
                Button(action: {

                    
                }) {
                    Text("Submit")
                        .font(.headline)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 14)
                        .background(tealGreen)
                        .cornerRadius(28)
                }
                .padding(.horizontal)
                .padding(.bottom, 40)
                
            }
            .padding(.top, 10)
        }
        
        // MARK: BACKGROUND
        .background(
            LinearGradient(
                colors: [
                    Color.white,
                    Color.white.opacity(0.90),
                    tealGreen.opacity(0.10)
                ],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()
        )
    }
    
    
    // MARK: REUSABLE COMPONENTS
    
    func groupTitle(_ text: String) -> some View {
        Text(text)
            .font(.headline)
            .padding(.horizontal)
    }
    
    func yesNoRow(binding: Binding<Bool?>) -> some View {
        HStack(spacing: 40) {
            yesNoButton(label: "Yes", selected: binding.wrappedValue == true) {
                binding.wrappedValue = true
            }
            yesNoButton(label: "No", selected: binding.wrappedValue == false) {
                binding.wrappedValue = false
            }
            Spacer()
        }
        .padding(.horizontal)
    }
    
    func yesNoButton(label: String, selected: Bool, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            HStack {
                Circle()
                    .stroke(Color.red, lineWidth: 1)
                    .background(Circle().fill(selected ? Color.red : Color.white))
                    .frame(width: 18, height: 18)
                
                Text(label)
                    .font(.subheadline)
                    .foregroundColor(.black)
            }
        }
    }
    
    func inputField(label: String, text: Binding<String>, placeholder: String) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(label)
                .padding(.horizontal)
            
            TextField(placeholder, text: text)
                .padding()
                .background(Color.white)
                .cornerRadius(12)
                .shadow(color: .gray.opacity(0.25), radius: 3)
                .padding(.horizontal)
        }
    }
}

