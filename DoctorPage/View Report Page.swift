import SwiftUI

struct DoctorReportViewPage: View {
    @Binding var path: NavigationPath

    // Teal Green (00BFA6)
    let teal = Color(red: 0/255, green: 191/255, blue: 166/255)
    
    // Example reports
    @State var reports: [MedicalReport] = [
        MedicalReport(id: UUID(), fileName: "Blood Report.pdf", fileURL: URL(fileURLWithPath: "")),
        MedicalReport(id: UUID(), fileName: "Ultrasound Scan.png", fileURL: URL(fileURLWithPath: "")),
        MedicalReport(id: UUID(), fileName: "HB Level Report.txt", fileURL: URL(fileURLWithPath: ""))
    ]
    
    @State private var previewItem: PreviewItem? = nil
    
    var body: some View {
        
        VStack(alignment: .leading, spacing: 20) {
            
            // MARK: HEADER
            HStack {
//                Image(systemName: "chevron.left")
//                    .foregroundColor(teal)
                Text("Patient Reports")
                    .font(.headline)
                    .foregroundColor(.black)
                Spacer()
            }
            .padding()
            
            
            Text("Recent Uploaded Reports")
                .font(.title3.bold())
                .foregroundColor(.black)
                .padding(.horizontal)
            
            
            // MARK: REPORT LIST
            ScrollView {
                VStack(spacing: 15) {
                    ForEach(reports) { report in
                        reportRow(report)
                    }
                }
                .padding(.horizontal)
            }
            
            Spacer()
        }
        
        // MARK: PREVIEW SHEET
        .sheet(item: $previewItem) { item in
            ReportPreviewView(url: item.url)
        }
        
        // MARK: WHITE + TEAL GREEN BACKGROUND
        .background(
            LinearGradient(
                colors: [.white, teal.opacity(0.25), teal.opacity(0.45)],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()
        )
    }
    
    
    // MARK: ROW UI
    @ViewBuilder
    func reportRow(_ report: MedicalReport) -> some View {
        Button(action: {
            previewItem = PreviewItem(url: report.fileURL)
        }) {
            HStack(spacing: 15) {
                
                Image(systemName: "doc.text.fill")
                    .font(.title)
                    .foregroundColor(teal)
                
                VStack(alignment: .leading) {
                    Text(report.fileName)
                        .font(.headline)
                        .foregroundColor(.black)
                    
                    Text("Tap to view report")
                        .font(.caption)
                        .foregroundColor(.gray)
                }
                
                Spacer()
                
                Image(systemName: "chevron.right")
                    .foregroundColor(.gray)
            }
            .padding()
            .background(Color.white)
            .cornerRadius(12)
            .shadow(color: .black.opacity(0.08), radius: 4)
        }
    }
}


// MARK: DATA MODELS
struct MedicalReport: Identifiable {
    let id: UUID
    let fileName: String
    let fileURL: URL
}

struct PreviewItem: Identifiable {
    let id = UUID()
    let url: URL
}



// MARK: PREVIEW VIEW
struct ReportPreviewView: View {
    let url: URL
    var body: some View {
        VStack {
            Text("Preview: \(url.lastPathComponent)")
                .font(.headline)
                .padding()
            
            Spacer()
            
            Text("Report preview will be shown here.")
                .foregroundColor(.gray)
            
            Spacer()
        }
    }
}


//// MARK: PREVIEW
//#Preview {
//    DoctorReportViewPage()
//}
//
