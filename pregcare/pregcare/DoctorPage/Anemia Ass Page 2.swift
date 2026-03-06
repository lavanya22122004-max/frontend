
import SwiftUI

struct MentzerIndexPage: View {
    @Binding var path:NavigationPath
    @Environment(\.dismiss) var dismiss
    
    // Dropdown states
    @State private var selectedMentzer = "Select the Level"
    @State private var showDropdown = false
    
    // Yes/No selection
    @State private var sufferingIDA: Bool? = nil  // Iron Deficiency Anemia
    
    // Input text
    @State private var idaValue = ""
    @State private var notes = ""
    
    // Teal Green
    let tealGreen = Color(red: 0/255, green: 191/255, blue: 166/255)
    
    var body: some View {
        ZStack {
            
            // MARK: - BACKGROUND
            LinearGradient(colors: [tealGreen.opacity(0.15), .white],
                           startPoint: .top,
                           endPoint: .bottom)
                .ignoresSafeArea()
            
            VStack {
                
                // MARK: TOP BAR
                HStack {
                    Button(action: { dismiss() }) {
//                        HStack(spacing: 6) {
//                            Image(systemName: "chevron.left")
//                                .foregroundColor(tealGreen)
//                            Text("Home")
//                                .foregroundColor(tealGreen)
//                        }
                    }
                    Spacer()
                }
                .padding(.horizontal)
                .padding(.top, 10)
                
                ScrollView(showsIndicators: false) {
                    VStack(alignment: .leading, spacing: 22) {
                        
                        // TITLE
                        Text("Mentzer index Level")
                            .font(.headline)
                        
                        // MARK: DROPDOWN MENU
                        Button(action: { showDropdown.toggle() }) {
                            HStack {
                                Text(selectedMentzer)
                                    .foregroundColor(.black)
                                Spacer()
                                Image(systemName: "chevron.down")
                                    .foregroundColor(.black)
                            }
                            .padding()
                            .background(Color.white)
                            .cornerRadius(12)
                            .shadow(radius: 3)
                        }
                        
                        if showDropdown {
                            VStack(spacing: 10) {
                                dropdownItem("Less than 13")
                                dropdownItem("Equal to 13")
                                dropdownItem("Greater than 13")
                            }
                            .padding(.horizontal)
                        }
                        
                        
                        // MARK: YES / NO SECTION
                        Text("Suffering from Iron Deficiency Anemia")
                            .font(.subheadline)
                        
                        HStack(spacing: 20) {
                            yesNoButton(label: "Yes", value: true)
                            yesNoButton(label: "No", value: false)
                        }
                        
                        
                        // MARK: IRON DEFICIENCY VALUE
                        HStack {
                            Text("Iron deficiency anemia =")
                            TextField("Value", text: $idaValue)
                                .padding(8)
                                .frame(width: 120)
                                .background(Color(.systemGray4))
                                .cornerRadius(8)
                        }
                        .padding(.top, 5)
                        
                        
                        // MARK: NOTES
                        Text("Any Other Reports")
                            .font(.subheadline)
                        
                        TextField("Write a note....", text: $notes, axis: .vertical)
                            .padding()
                            .frame(height: 140)
                            .background(Color.teal.opacity(0.15))
                            .cornerRadius(15)
                        
                    }
                    .padding()
                }
                
                // MARK: SUBMIT BUTTON
                Button(action: {
                    print("Submitted!")
                }) {
                    Text("Submit")
                        .foregroundColor(.white)
                        .font(.headline)
                        .frame(maxWidth: .infinity)
                        .frame(height: 55)
                        .background(tealGreen)
                        .cornerRadius(20)
                }
                .padding(.horizontal)
                .padding(.bottom)
            }
        }
    }
    
    
    // MARK: - DROPDOWN ITEM
    func dropdownItem(_ title: String) -> some View {
        Button(action: {
            selectedMentzer = title
            showDropdown = false
        }) {
            Text(title)
                .padding()
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(Color.white)
                .cornerRadius(10)
                .shadow(radius: 2)
        }
    }
    
    
    // MARK: - YES / NO BUTTONS
    func yesNoButton(label: String, value: Bool) -> some View {
        Button(action: {
            sufferingIDA = value
        }) {
            HStack(spacing: 8) {
                Circle()
                    .stroke(Color.black, lineWidth: 1)
                    .background(
                        Circle()
                            .fill(sufferingIDA == value ? Color.red : Color.white)
                    )
                    .frame(width: 18, height: 18)
                
                Text(label)
                    .foregroundColor(.black)
            }
            .padding(.vertical, 6)
            .padding(.horizontal, 14)
            .background(Color.white)
            .cornerRadius(10)
            .shadow(radius: 2)
        }
    }
}

//#Preview {
//    MentzerIndexPage()
//}
