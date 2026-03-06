import SwiftUI
struct AnemiaPage1: View {
    @Binding var path:NavigationPath


    @Environment(\.dismiss) var dismiss
    
    @State private var hbLevel = "Select the Level"
    @State private var showDropdown = false
    
    @State private var bloodTransfusion: Bool? = nil
    @State private var bleedingDisorder: Bool? = nil
    
    @State private var mcv = ""
    @State private var mch = ""
    @State private var mchc = ""
    @State private var rdw = ""
    
    // Teal Green (#00BFA6)
    let tealGreen = Color(red: 0/255, green: 191/255, blue: 166/255)
    
    var body: some View {
        ZStack {
            
            // MARK: - BEAUTIFUL BACKGROUND
            LinearGradient(
                colors: [tealGreen.opacity(0.15), .white],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()
            
            VStack(spacing: 0) {
                
                // MARK: - TOP BAR
                HStack {
                    Button(action: { dismiss() }) {
                        HStack(spacing: 6) {
//                            Image(systemName: "chevron.left")
//                                .foregroundColor(tealGreen)
//                            Text("Home")
//                                .foregroundColor(tealGreen)
                        }
                        .font(.headline)
                    }
                    Spacer()
                }
                .padding()
                
                // MARK: - BEAUTIFUL ROUNDED CONTAINER
                ScrollView {
                    VStack(alignment: .leading, spacing: 22) {
                        
                        Text("Choose the Hemoglobin level")
                            .font(.headline)
                        
                        // Dropdown
                        Button(action: { showDropdown.toggle() }) {
                            HStack {
                                Text(hbLevel)
                                    .foregroundColor(.black)
                                Spacer()
                                Image(systemName: "chevron.down")
                            }
                            .padding()
                            .background(Color.white)
                            .cornerRadius(12)
                            .shadow(color: .black.opacity(0.15), radius: 4)
                        }
                        
                        if showDropdown {
                            VStack(spacing: 8) {
                                dropdownOption("> 11 gm/dl")
                                dropdownOption("9 – 10.9 gm/dl")
                                dropdownOption("7 – 8.9 gm/dl")
                            }
                            .padding()
                            .background(Color.white)
                            .cornerRadius(12)
                            .shadow(radius: 3)
                        }
                        
                        
                        yesNoSection(title: "Any history of Blood transfusion", value: $bloodTransfusion)
                        yesNoSection(title: "History of Bleeding disorder", value: $bleedingDisorder)
                        
                        
                        inputField(title: "What is your MCV", text: $mcv)
                        inputField(title: "What is your MCH", text: $mch)
                        inputField(title: "What is your MCHC", text: $mchc)
                        inputField(title: "What is your RDW", text: $rdw)
                        
                    }
                    .padding()
                    .background(Color(.systemGray6))
                    .cornerRadius(25)
                    .padding(.horizontal)
                    .shadow(color: .black.opacity(0.1), radius: 6)
                    .padding(.top, 10)
                }
                
                // MARK: NEXT BUTTON
                Button(action: {
                    path.append(AppRoute .nextpage)
                }) {
                    
                    Text("Next")
                        .foregroundColor(.white)
                        .font(.headline)
                        .frame(maxWidth: .infinity)
                        .frame(height: 55)
                        .background(tealGreen)
                        .cornerRadius(18)
                        .padding(.horizontal)
                        .padding(.bottom, 10)
                }
            }
        }
    }
    
    
    // MARK: - DROPDOWN OPTION
    func dropdownOption(_ option: String) -> some View {
        Button(action: {
            hbLevel = option
            showDropdown = false
        }) {
            Text(option)
                .padding()
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(Color(.systemGray5))
                .cornerRadius(8)
        }
    }
    
    
    // MARK: - YES/NO SECTION
    func yesNoSection(title: String, value: Binding<Bool?>) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(.subheadline)
                .fontWeight(.medium)
            
            HStack(spacing: 14) {
                yesNoButton("Yes", value: value, setValue: true)
                yesNoButton("No", value: value, setValue: false)
            }
        }
    }
    
    func yesNoButton(_ text: String, value: Binding<Bool?>, setValue: Bool) -> some View {
        Button {
            value.wrappedValue = setValue
        } label: {
            HStack {
                Circle()
                    .stroke(Color.black, lineWidth: 1)
                    .background(Circle().fill(value.wrappedValue == setValue ? Color.red : Color.white))
                    .frame(width: 18, height: 18)
                
                Text(text)
                    .foregroundColor(.black)
            }
            .padding(.horizontal)
            .padding(.vertical, 8)
            .background(Color.white)
            .cornerRadius(10)
            .shadow(radius: 2)
        }
    }
    
    
    // MARK: - INPUT FIELD UI
    func inputField(title: String, text: Binding<String>) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(title)
            
            TextField("Enter \(title) Value", text: text)
                .padding()
                .background(Color.white)
                .cornerRadius(12)
                .shadow(radius: 2)
        }
    }
}

//#Preview {
//    AnemiaPage1()
//}

