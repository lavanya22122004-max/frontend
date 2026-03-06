import SwiftUI

struct DoctorBPViewPage: View {

    @Binding var path: NavigationPath
    
    let bpRange: String
    let headache: Bool
    let swelling: Bool
    let visionIssue: Bool
    let systolic: String
    let diastolic: String
    
    let teal = Color(red: 0/255, green: 191/255, blue: 166/255)

    var body: some View {
        
        ScrollView(showsIndicators: false) {
            VStack(alignment: .leading, spacing: 24) {
                
                
                // MARK: - HEADER
                HStack {
                    Button(action: { path.removeLast() }) {
//                        HStack(spacing: 6) {
//                            Image(systemName: "chevron.left")
//                                .foregroundColor(teal)
//                            Text("Back")
//                                .foregroundColor(teal)
//                                .font(.headline)
//                        }
                    }
                    Spacer()
                }
                .padding(.horizontal)
                .padding(.top, 12)
                
                
                Text("BP Assessment Details")
                    .font(.title2.bold())
                    .padding(.horizontal)
                
                
                // MARK: - BP RANGE
                doctorInfoCard(title: "Blood Pressure Range", value: bpRange)
                
                
                // MARK: - HEADACHE
                doctorInfoCard(title: "Experiencing Severe Headache?", value: headache ? "Yes" : "No")
                
                
                // MARK: - SWELLING
                doctorInfoCard(title: "Any Swelling in Hands or Face?", value: swelling ? "Yes" : "No")
                
                
                // MARK: - VISION ISSUE
                doctorInfoCard(title: "Any Vision Issues (Blurring / Spots)?", value: visionIssue ? "Yes" : "No")
                
                
                // MARK: - SYSTOLIC
                doctorInfoCard(title: "Systolic (Upper BP Value)", value: systolic + " mmHg")
                
                
                // MARK: - DIASTOLIC
                doctorInfoCard(title: "Diastolic (Lower BP Value)", value: diastolic + " mmHg")
                
                
                Spacer().frame(height: 30)
            }
            .padding(.top, 10)
        }
        
        .background(
            LinearGradient(colors: [.white, teal.opacity(0.08)],
                           startPoint: .top,
                           endPoint: .bottom)
                .ignoresSafeArea()
        )
    }
    
    
    // MARK: - REUSABLE DOCTOR INFO CARD
    func doctorInfoCard(title: String, value: String) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            
            Text(title)
                .font(.headline)
                .foregroundColor(.black)
            
            Text(value)
                .font(.body)
                .foregroundColor(.black)
                .padding()
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(Color.white)
                .cornerRadius(12)
                .shadow(color: .gray.opacity(0.25), radius: 3)
        }
        .padding(.horizontal)
    }
}
//#Preview {
//    NavigationStack {
//        DoctorBPViewPage(
//            path: .constant(NavigationPath()),
//            bpRange: "140 / 90 mmHg (Stage 1 Hypertension)",
//            headache: true,
//            swelling: false,
//            visionIssue: true,
//            systolic: "140",
//            diastolic: "90"
//        )
//    }
//}

