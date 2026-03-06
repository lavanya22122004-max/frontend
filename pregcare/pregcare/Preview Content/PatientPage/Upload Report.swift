import SwiftUI

struct UploadMedicalRecordView: View {
 @Binding var path: NavigationPath

    
    @Environment(\.dismiss) var dismiss
    
    // Teal Green Color (00BFA6)
    let tealGreen = Color(red: 0/255, green: 191/255, blue: 166/255)
    
    var body: some View {
        VStack(spacing: 30) {
// MARK: - Back Button + Title
//            HStack {
//                Button(action: { dismiss() }) {
//                    HStack(spacing: 4) {
//                        Image(systemName: "chevron.left")
//                            .font(.headline)
//                            .foregroundColor(tealGreen)
//                        
//                        Text("Home")
//                            .font(.headline)
//                            .foregroundColor(tealGreen)
//                    }
//                }
//                Spacer()
//            }
//            .padding(.horizontal)
//            .padding(.top, 10)
            
            
            // MARK: - Illustration Image
            Image("medical_record")   // replace with your asset
                .resizable()
                .scaledToFit()
                .frame(width: 180, height: 180)
                .padding(.top, 20)
            
            
            // MARK: - Title
            Text("Add a medical record.")
                .font(.title3.bold())
                .foregroundColor(.black)
            
            
            // MARK: - Subtitle
            Text("A detailed health history helps a doctor diagnose you better.")
                .font(.subheadline)
                .foregroundColor(.gray)
                .multilineTextAlignment(.center)
                .padding(.horizontal, 24)
            
            
            // MARK: - Upload Button
            Button(action: {
                print("Upload tapped")
            }) {
                Text("Upload")
                    .font(.headline)
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(tealGreen)
                    .cornerRadius(10)
            }
            .padding(.horizontal, 40)
            
            Spacer()
        }
        .padding(.top, 20)
        .background(
            LinearGradient(
                colors: [tealGreen.opacity(0.20), Color.white],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()
        )
    }
}

//#Preview {
//    UploadMedicalRecordView()
//}
//
