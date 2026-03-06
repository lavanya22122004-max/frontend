import SwiftUI

struct PregCareHomeView: View {
    @Binding var path: NavigationPath
    
    var body: some View {
        VStack(spacing: 0) {
            
            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading, spacing: 25) {
                    
                    // MARK: - TOP HEADER
                    ZStack(alignment: .leading) {
                        LinearGradient(colors: [.green.opacity(0.7), .green.opacity(0.4)],
                                       startPoint: .topLeading,
                                       endPoint: .bottomTrailing)
                            .frame(height: 140)
                            .cornerRadius(18)
                            .shadow(color: .black.opacity(0.1), radius: 8, x: 0, y: 5)
                        
                        VStack(alignment: .leading, spacing: 6) {
                            Text("Good Morning ☀️")
                                .foregroundColor(.white.opacity(0.9))
                                .font(.subheadline)
                            
                            Text("PregCare User")
                                .font(.title2.bold())
                                .foregroundColor(.white)
                        }
                        .padding()
                    }
                    .padding(.horizontal)
                    
                    // MARK: QUICK ACTION TITLE
                    Text("Quick Actions")
                        .font(.headline)
                        .padding(.horizontal)
                    
                    
                    // MARK: - GRID BUTTONS
                    LazyVGrid(columns: [
                        GridItem(.flexible(), spacing: 20),
                        GridItem(.flexible(), spacing: 20)
                    ], spacing: 22) {
                        
                        // 👉 Navigation added here
                        
                        featureButton(icon: "drop.fill", color: .red, title: "Anemia Info") {
                            path.append(AppRoute.anemia)
                        }
                        
                        featureButton(icon: "heart.fill", color: .purple, title: "Hypertension Info") {
                            path.append(AppRoute.hypertension)
                        }
                        
                        featureButton(icon: "leaf.circle.fill", color: .green, title: "Nutrition") {
                            path.append(AppRoute.nutrition)
                        }
                        
                        featureButton(icon: "book.fill", color: .green, title: "Awareness Articles") {
                            path.append(AppRoute.awareness)
                        }
                        
                        
                        featureButton(icon: "calendar.badge.plus", color: .orange, title: "Doctor Consult") {
                            path.append(AppRoute.doctorConsult(userName: "username"))
                        }
                        
                        featureButton(icon: "arrow.up.doc", color: .red, title: "Upload") {
                            path.append(AppRoute .upload)
                        }
                        featureButton(icon: "heart.text.square.fill", color: .red, title: "BP Assessment") {
                            path.append(AppRoute .bpAssessment)
                        }
                        featureButton(icon: "drop.fill", color: .red, title: "HP Assessment") {
                            path.append(AppRoute .hbAssessment)
                        }
                    }
                    .padding(.horizontal)
                }
                .padding(.top, 15)
            }
        }
        .background(
            LinearGradient(colors: [.white, .green.opacity(0.08)],
                           startPoint: .top,
                           endPoint: .bottom)
                .ignoresSafeArea()
        )
    }
    
    
    // MARK: - FEATURE BUTTON WITH ACTION
    func featureButton(icon: String, color: Color, title: String, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            ZStack {
                RoundedRectangle(cornerRadius: 16)
                    .fill(Color.white)
                    .shadow(color: .black.opacity(0.05), radius: 6, x: 0, y: 4)
                    .frame(height: 110)
                
                VStack(spacing: 12) {
                    Image(systemName: icon)
                        .foregroundColor(color)
                        .font(.system(size: 28))
                    
                    Text(title)
                        .font(.subheadline)
                        .foregroundColor(.black)
                }
            }
        }
        .buttonStyle(.plain)
    }
}
//
//#Preview {
//    PregCareHomeView(path: .constant(NavigationPath()))
//}
