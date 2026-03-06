import SwiftUI

struct DoctorViewAnemiaForm: View {
   
    @Binding var path: NavigationPath
    
    // ----------- Values Coming From Patient Form ----------
    let hbLevel: String
    let bloodTransfusion: Bool
    let bleedingDisorder: Bool
    let mcv: String
    let mch: String
    let mchc: String
    let rdw: String
    
    let mentzerLevel: String
    let ironDeficiency: Bool
    let ironResult: String
    let doctorNote: String
    
    // App Color
    let teal = Color(red: 0/255, green: 191/255, blue: 166/255)

    
    var body: some View {
        
        ScrollView(showsIndicators: false) {
            VStack(alignment: .leading, spacing: 28) {
                
                
                // MARK: HEADER
                HStack {
                    Button(action: { path.removeLast() }) {
                        HStack(spacing: 5) {
//                            Image(systemName: "chevron.left")
//                                .foregroundColor(teal)
//                            Text("Home")
//                                .foregroundColor(teal)
//                                .font(.headline)
                        }
                    }
                    Spacer()
                }
                .padding(.horizontal)
                .padding(.top, 12)
                
                
                Text("Hemoglobin Assessment Details")
                    .font(.title2.bold())
                    .padding(.horizontal)
                
                
                // MARK: HB LEVEL
                doctorInfoCard(title: "Hemoglobin Level", value: hbLevel)
                
                
                doctorInfoCard(title: "Any history of Blood transfusion",
                               value: bloodTransfusion ? "Yes" : "No")
                
                doctorInfoCard(title: "History of Bleeding disorder",
                               value: bleedingDisorder ? "Yes" : "No")
                
                
                doctorInfoCard(title: "MCV", value: mcv + " fL")
                doctorInfoCard(title: "MCH", value: mch + " pg")
                doctorInfoCard(title: "MCHC", value: mchc + " g/dL")
                doctorInfoCard(title: "RDW", value: rdw + " %")
                
                
                // ------------------- PAGE 2 -------------------
                
                Text("Mentzer Index Evaluation")
                    .font(.title3.bold())
                    .padding(.horizontal)
                
                
                doctorInfoCard(title: "Mentzer Index Level", value: mentzerLevel)
                
                
                doctorInfoCard(title: "Suffering From Iron Deficiency Anemia",
                               value: ironDeficiency ? "Yes" : "No")
                
                
                doctorInfoCard(title: "Iron Deficiency Result",
                               value: ironResult)
                
                
                doctorNoteCard(title: "Doctor Notes / Additional Reports",
                                value: doctorNote)
                
                
                Spacer().frame(height: 40)
            }
            .padding(.top, 10)
        }
        
        .background(
            LinearGradient(colors: [.white, teal.opacity(0.10)],
                           startPoint: .top,
                           endPoint: .bottom)
                .ignoresSafeArea()
        )
    }
    
    
    // MARK: REUSABLE CARD
    func doctorInfoCard(title: String, value: String) -> some View {
        
        VStack(alignment: .leading, spacing: 6) {
            Text(title)
                .font(.headline)
            
            Text(value)
                .font(.body)
                .padding()
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(Color.white)
                .cornerRadius(12)
                .shadow(color: .gray.opacity(0.25), radius: 3)
        }
        .padding(.horizontal)
    }
    
    // MARK: NOTE CARD
    func doctorNoteCard(title: String, value: String) -> some View {
        
        VStack(alignment: .leading, spacing: 6) {
            Text(title)
                .font(.headline)
            
            Text(value.isEmpty ? "No additional notes" : value)
                .font(.body)
                .foregroundColor(.black)
                .padding()
                .frame(maxWidth: .infinity, alignment: .topLeading)
                .frame(height: 150)
                .background(Color.white)
                .cornerRadius(12)
                .shadow(color: .gray.opacity(0.25), radius: 3)
        }
        .padding(.horizontal)
    }
}

//#Preview {
//    NavigationStack {
//        DoctorHbFullReportView(
//            path: .constant(NavigationPath()),
//            hbLevel: "9 – 10.9 gm/dl",
//            bloodTransfusion: true,
//            bleedingDisorder: false,
//            mcv: "72",
//            mch: "24",
//            mchc: "30",
//            rdw: "18",
//            mentzerLevel: "Suggestive of IDA",
//            ironDeficiency: true,
//            ironResult: "Likely Iron Deficiency Anemia",
//            doctorNote: "Patient requires follow-up and repeat test after 2 weeks."
//        )
//    }
//}
