import SwiftUI

struct LabReportPage: View {
    @Binding var path:NavigationPath
    @Environment(\.dismiss) var dismiss
    
    // INPUT FIELDS
    @State private var sgot = ""
    @State private var sgpt = ""
    @State private var albumin = ""
    @State private var totalProtein = ""
    @State private var directBilirubin = ""
    @State private var totalBilirubin = ""
    
    @State private var urea = ""
    @State private var urineAlbumin = ""
    @State private var urineKetone = ""
    @State private var urineSugar = ""
    
    let tealGreen = Color(red: 0/255, green: 191/255, blue: 166/255)
    
    var body: some View {
        
        ScrollView {
            VStack(alignment: .leading, spacing: 25) {
                
                // MARK: - HEADER
                HStack {
                    Button(action: { dismiss() }) {
                        HStack(spacing: 5) {
//                            Image(systemName: "chevron.left")
//                                .foregroundColor(tealGreen)
//                            Text("Home")
//                                .foregroundColor(tealGreen)
                        }
                    }
                    Spacer()
                }
                .padding(.horizontal)
                .padding(.top, 10)
                
                
                // MARK: - LFT REPORT SECTION
                Text("LFT Report")
                    .font(.headline)
                    .padding(.horizontal)
                
                HStack {
                    Text("SGOT")
                    Spacer()
                    inputSmallField(text: $sgot)
                }
                .padding(.horizontal)
                
                HStack {
                    Text("SGPT")
                    Spacer()
                    inputSmallField(text: $sgpt)
                }
                .padding(.horizontal)
                
                inputField(title: "Albumin", text: $albumin)
                inputField(title: "Total protein", text: $totalProtein)
                inputField(title: "Direct Bilirubin", text: $directBilirubin)
                inputField(title: "Total Bilirubin", text: $totalBilirubin)
                
                
                // MARK: - RFT REPORT SECTION
                Text("RFT Report")
                    .font(.headline)
                    .padding(.horizontal)
                
                inputField(title: "UREA", text: $urea)
                inputField(title: "Urine Albumin", text: $urineAlbumin)
                inputField(title: "Urine ketone", text: $urineKetone)
                inputField(title: "Urine Sugar", text: $urineSugar)
                
                
                // MARK: - NEXT BUTTON
                Button(action: {}) {
                    Text("Submit")
                        .font(.headline)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 14)
                        .background(tealGreen)
                        .cornerRadius(25)
                }
                .padding(.horizontal)
                .padding(.bottom, 40)
            }
            .padding(.top, 10)
        }
        .background(
            LinearGradient(colors: [.white, tealGreen.opacity(0.08)],
                           startPoint: .top,
                           endPoint: .bottom)
                .ignoresSafeArea()
        )
    }
    
    
    // MARK: - REUSABLE COMPONENTS
    
    func inputField(title: String, text: Binding<String>) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(title)
                .padding(.horizontal)
            
            TextField("Enter the level", text: text)
                .padding()
                .background(Color(.systemGray6))
                .cornerRadius(12)
                .padding(.horizontal)
        }
    }
    
    func inputSmallField(text: Binding<String>) -> some View {
        TextField("", text: text)
            .padding(8)
            .frame(width: 130)
            .background(Color(.systemGray5))
            .cornerRadius(8)
            .foregroundColor(.black)
    }
}

//#Preview {
//    LabReportPage()
//}

