import SwiftUI

struct TrimesterWorkoutPage: View {
    @Binding var path:NavigationPath
    
    @Environment(\.dismiss) var dismiss
    let trimester: Int   // 1, 2, or 3
    
    struct VideoItem: Identifiable {
        let id = UUID()
        let title: String
        let icon: String
    }
    
    // MARK: - TRIMESTER BASED VIDEO LIST
    var videos: [VideoItem] {
        switch trimester {
        case 1:
            return [
                .init(title: "Light Stretching", icon: "pause.fill"),
                .init(title: "Breathing Exercise", icon: "pause.fill"),
                .init(title: "Neck & Shoulder Relaxation", icon: "play.fill"),
                .init(title: "Gentle Warm-Up", icon: "play.fill"),
                .init(title: "Morning Energy Boost", icon: "person.fill"),
                .init(title: "Basic Yoga Flow", icon: "play.fill")
            ]
            
        case 2:
            return [
                .init(title: "Prenatal Yoga Flow", icon: "pause.fill"),
                .init(title: "Pelvic Floor Strengthening", icon: "pause.fill"),
                .init(title: "Hip Mobility Routine", icon: "play.fill"),
                .init(title: "Full Body Stretch", icon: "play.fill"),
                .init(title: "Lower Back Relief", icon: "person.fill"),
                .init(title: "Safe Cardio Routine", icon: "play.fill")
            ]
            
        default: // Trimester 3
            return [
                .init(title: "Low Impact Cardio", icon: "pause.fill"),
                .init(title: "Back Pain Relief", icon: "pause.fill"),
                .init(title: "Deep Breathing for Labor", icon: "play.fill"),
                .init(title: "Side-Lying Stretch", icon: "play.fill"),
                .init(title: "Pelvic Mobility Movements", icon: "person.fill"),
                .init(title: "Relaxation Yoga", icon: "play.fill")
            ]
        }
    }
    
    var body: some View {
//        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    
                    // MARK: - BACK + HOME
                    HStack {
                        Button(action: { dismiss() }) {
                            Image(systemName: "chevron.left")
                                .font(.title3.bold())
                                .foregroundColor(Color(#colorLiteral(red: 0, green: 0.75, blue: 0.65, alpha: 1)))
                        }
                        
                        Text("Home")
                            .foregroundColor(Color(#colorLiteral(red: 0, green: 0.75, blue: 0.65, alpha: 1)))
                        
                        Spacer()
                    }
                    
                    // MARK: - PAGE TITLE
                    Text("Workout")
                        .font(.title.bold())
                        .foregroundColor(.black)
                    
                    Text("Warm up properly before exercising to prevent injury and make your workouts more effective.")
                        .font(.subheadline)
                        .foregroundColor(.gray)
                        .underline()
                        .padding(.bottom, 5)
                    
                    // MARK: - WORKOUT LIST CONTAINER
                    VStack(spacing: 18) {
                        ForEach(videos) { video in
                            videoCard(video: video)
                        }
                    }
                    .padding()
                    .background(Color(.systemGray4))
                    .cornerRadius(22)
                }
                .padding()
            }
            .background(
                LinearGradient(colors: [.white, .green.opacity(0.05)],
                               startPoint: .top,
                               endPoint: .bottom)
                    .ignoresSafeArea()
            )
            .navigationBarHidden(true)
        }
//    }
    
    // MARK: - Video Card UI
    func videoCard(video: VideoItem) -> some View {
        HStack(spacing: 16) {
            
            ZStack {
                Circle()
                    .fill(Color(#colorLiteral(red: 0, green: 0.75, blue: 0.65, alpha: 1)))
                    .frame(width: 50, height: 50)
                
                Image(systemName: video.icon)
                    .foregroundColor(.white)
                    .font(.title2.bold())
            }
            
            VStack(alignment: .leading, spacing: 4) {
                Text(video.title)
                    .font(.headline)
                
                Text("details")
                    .font(.caption)
                    .foregroundColor(.gray)
            }
            
            Spacer()
        }
        .padding()
        .background(Color(.systemGray5))
        .cornerRadius(18)
    }
}
//
//struct TrimesterWorkoutPage_Previews: PreviewProvider {
//    static var previews: some View {
//        TrimesterWorkoutPage(trimester: 1)
//    }
//}

