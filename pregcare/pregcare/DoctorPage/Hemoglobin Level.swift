import SwiftUI

struct HemoglobinRangeSelector: View {
    
    @Environment(\.dismiss) var dismiss
    
    @State private var selectedRange: String? = nil
    @State private var hbCategory: String = ""
    @State private var hbTips: String = ""
    
    var body: some View {
        VStack(spacing: 25) {
            
            // 🔙 BACK BUTTON
            HStack {
                Button(action: { dismiss() }) {
                    Image(systemName: "chevron.left")
                        .font(.title3.bold())
                        .foregroundColor(Color(hex: "00BFA6"))
                        .padding(8)
                        .background(.white)
                        .cornerRadius(8)
                        .shadow(radius: 2)
                }
                Spacer()
            }
            .padding(.horizontal)
            .padding(.top, 10)
            
            
            // TITLE
            Text("Select Hemoglobin Level")
                .font(.title2.bold())
                .foregroundColor(.black)
                .multilineTextAlignment(TextAlignment.center)
            
            // BUTTONS FOR LEVELS
            VStack(spacing: 25) {
                hbButton("> 11 gm/dl")
                hbButton("10 – 10.9 gm/dl")
                hbButton("7 – 9.9 gm/dl")
            }
            .padding(.horizontal)
            
            
            // SHOW RESULT + CATEGORY + TIPS
            if let range = selectedRange {
                VStack(spacing: 14) {
                    
                    Text("Selected: \(range)")
                        .font(.headline)
                        .foregroundColor(Color(hex: "00BFA6"))
                    
                    // CATEGORY TITLE
                    Text(hbCategory)
                        .font(.title3.bold())
                        .foregroundColor(hbCategoryColor())
                        .padding(.vertical, 8)
                        .padding(.horizontal, 14)
                        .background(Color.white)
                        .cornerRadius(12)
                        .shadow(radius: 2)
                    
                    // TIPS CARD
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Tips")
                            .font(.headline)
                            .foregroundColor(Color(hex: "00BFA6"))
                        
                        Text(hbTips)
                            .font(.subheadline)
                            .foregroundColor(.gray)
                            .multilineTextAlignment(.leading)
                    }
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(Color.white)
                    .cornerRadius(12)
                    .shadow(radius: 3)
                    
                    
                    // NEXT BUTTON
                    NavigationLink(destination: Text("Next Page Here")) {
                        Text("Next")
                            .font(.headline)
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 12)
                            .background(Color(hex: "00BFA6"))
                            .cornerRadius(25)
                            .shadow(radius: 3)
                    }
                    .padding(.top, 10)
                }
                .padding(.horizontal)
            }
            
            Spacer()
        }
        .padding(.bottom, 20)
        
        // 🌿 BACKGROUND COLOR #00BFA6 → White gradient
        .background(
            LinearGradient(colors: [Color(hex: "00BFA6").opacity(0.20), .white],
                           startPoint: .top,
                           endPoint: .bottom)
                .ignoresSafeArea()
        )
    }
    
    
    // MARK: - BUTTON COMPONENT
    func hbButton(_ title: String) -> some View {
        Button(action: {
            selectedRange = title
            categorizeHB(title)
        }) {
            Text(title)
                .font(.headline)
                .foregroundColor(.white)
                .padding()
                .frame(maxWidth: .infinity)
                .background(Color(hex: "00BFA6"))
                .cornerRadius(25)
                .shadow(radius: 5)
        }
    }
    
    
    // MARK: - CATEGORY LOGIC + TIPS
    func categorizeHB(_ range: String) {
        switch range {
            
        case "> 11 gm/dl":
            hbCategory = "Normal Hemoglobin"
            hbTips = """
Your hemoglobin level is normal.  
• Continue your regular diet  
• Take iron + folic acid supplements  
• Stay hydrated  
• Maintain balanced meals daily
"""
            
        case "10 – 10.9 gm/dl":
            hbCategory = "Mild Anemia"
            hbTips = """
Your hemoglobin level is low.  
• Add iron-rich foods (spinach, beetroot, dates)  
• Take iron supplements after doctor's advice  
• Avoid tea/coffee after meals  
• Include vitamin C foods to improve absorption
"""
            
        case "7 – 9.9 gm/dl":
            hbCategory = "Severe Anemia (High Risk)"
            hbTips = """
This level is dangerous for pregnancy.  
• Consult your doctor immediately  
• Follow strict iron supplementation  
• Eat iron-rich foods daily  
• Include vitamin C foods for absorption  
• Improve diet quality urgently
"""
            
        default:
            hbCategory = ""
            hbTips = ""
        }
    }
    
    
    // MARK: - CATEGORY COLOR LOGIC
    func hbCategoryColor() -> Color {
        switch hbCategory {
        case "Normal Hemoglobin":
            return .green
        case "Mild Anemia":
            return .orange
        case "Severe Anemia (High Risk)":
            return .red
        default:
            return .black
        }
    }
}


// MARK: - HEX COLOR EXTENSION
extension Color {
    init(hex: String) {
        let scanner = Scanner(string: hex)
        _ = scanner.scanString("#")
        
        var rgb: UInt64 = 0
        scanner.scanHexInt64(&rgb)
        
        let r = Double((rgb >> 16) & 0xFF) / 255
        let g = Double((rgb >>  8) & 0xFF) / 255
        let b = Double((rgb >>  0) & 0xFF) / 255
        
        self.init(red: r, green: g, blue: b)
    }
}


#Preview {
    NavigationStack {
        HemoglobinRangeSelector()
    }
}

