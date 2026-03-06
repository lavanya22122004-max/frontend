import SwiftUI

struct SimpleTabBarView: View {
    @Binding var path: NavigationPath
    
    var body: some View {
        TabView {
            
            // HOME TAB
            PregCareHomeView(path: $path)
                .tabItem {
                    Image(systemName: "house.fill")
                    Text("Home")
                }
            
            // WORKOUT TAB
            TrimesterWorkoutPage(path: $path, trimester: 1)
                .tabItem {
                    Image(systemName: "figure.walk")
                    Text("Workouts")
                }
            
            // DIET TAB
            DietPlanPage()
                .tabItem {
                    Image(systemName: "fork.knife")
                    Text("Diet")
                }
            
            // UPLOAD TAB
            PatientProfileView(path:$path)
                .tabItem {
                    Image(systemName: "person.fill")
                    Text("Profile")
                }
        }
        .accentColor(Color(red: 0/255, green: 191/255, blue: 166/255)) // Teal Green
        .navigationBarBackButtonHidden(true)
    }
}
//// MARK: - Preview
//
//#Preview {
//    SimpleTabBarView(path: .constant(NavigationPath()))
//}
//
////
