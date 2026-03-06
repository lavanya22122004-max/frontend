import SwiftUI

struct WelcomeView: View {
    
    
    
    @Binding var path: NavigationPath
    
    var body: some View {
      
            ZStack {
                
                // MARK: - White + Green Static Background
                LinearGradient(
                    gradient: Gradient(colors: [
                        Color.white,
                        Color(#colorLiteral(red: 0.0, green: 0.75, blue: 0.65, alpha: 1.0)),
                        Color.white
                    
                    ]),
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .ignoresSafeArea()
                
                // MARK: - Soft Static Shapes (No animation)
                Circle()
                    .fill(Color.white.opacity(0.25))
                    .frame(width: 260, height: 260)
                    .offset(x: -100, y: -180)
                    .blur(radius: 35)
                
                Circle()
                    .fill(Color.white.opacity(0.15))
                    .frame(width: 180, height: 180)
                    .offset(x: 100, y: 180)
                    .blur(radius: 35)
                
                
                // MARK: - Main Content
                VStack(spacing: 25) {
                    
               
                    
                    // WELCOME TEXT
                    Text("Welcome")
                        .font(.title)
                        .fontWeight(.semibold)
                        .foregroundColor(.black)
                    
                   
                    
            
                    // LOGO (No animation)
                    Image("Image")   // <-- your logo name
                        .resizable()
                        .scaledToFit()
                        .frame(width: 150, height: 150)
                        .clipShape(Circle())
                        .shadow(color: .black.opacity(0.2), radius: 12, y: 6)
                    
    
                   
                    Button(action: {
                        path.append(AppRoute.login)
                    }) {
                        Text("Get Start")
                            .foregroundColor(.white)
                            .frame(width: 180, height: 45)
                            .background(Color(#colorLiteral(red: 0.0, green: 0.75, blue: 0.65, alpha: 1.0)))
                            .cornerRadius(12)
                            .shadow(color: .black.opacity(0.25), radius: 8, y: 4)
                    }
                }
                .padding()
                
                
                Spacer()
                
               
            
           
        }
    }
}





struct CustomLabelText: View {
    
    var text: String
    var fontSize: CGFloat = 14
    var fontColor: Color = .gray
    var fontWeight: Font.Weight = .regular
    
    var body: some View {
        Text(text)
            .font(.system(size: fontSize, weight: fontWeight))
            .foregroundColor(fontColor)
            .frame(maxWidth: .infinity, alignment: .leading)
    }
}

