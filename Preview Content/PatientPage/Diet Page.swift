import SwiftUI

struct DietPlanPage: View {

    @Environment(\.dismiss) var dismiss
    @State private var selectedTab = "Non-Veg"
    
    let tabs = ["Veg", "Non-Veg", "Nuts", "Dairy"]
    
    struct FoodItem: Identifiable {
        let id = UUID()
        let name: String
        let serving: String
        let calories: String
    }
    
    // MARK: - DIET DATA
    
    let vegList: [FoodItem] = [
        .init(name: "Idli", serving: "2 pieces", calories: "48 Calories"),
        .init(name: "Chapati", serving: "1 piece", calories: "120 Calories"),
        .init(name: "Poha", serving: "1 bowl", calories: "158 Calories"),
        .init(name: "Upma", serving: "1 bowl", calories: "190 Calories")
    ]
    
    let nonVegList: [FoodItem] = [
        .init(name: "Eggs", serving: "2 pieces", calories: "155 Calories"),
        .init(name: "Chicken Soup", serving: "1 bowl", calories: "134 Calories"),
        .init(name: "Fish Fry", serving: "1 piece", calories: "240 Calories"),
        .init(name: "Aloo Paratha", serving: "1 piece", calories: "182 Calories"),
        .init(name: "Banana", serving: "1 piece", calories: "117 Calories"),
        .init(name: "Coffee", serving: "1 cup", calories: "135 Calories")
    ]
    
    let nutsList: [FoodItem] = [
        .init(name: "Almonds", serving: "8 pieces", calories: "56 Calories"),
        .init(name: "Walnuts", serving: "5 halves", calories: "130 Calories"),
        .init(name: "Raisins", serving: "2 tbsp", calories: "86 Calories"),
        .init(name: "Dates", serving: "3 pieces", calories: "68 Calories")
    ]
    
    let dairyList: [FoodItem] = [
        .init(name: "Milk", serving: "1 glass", calories: "167 Calories"),
        .init(name: "Curd", serving: "1 bowl", calories: "98 Calories"),
        .init(name: "Paneer", serving: "50g", calories: "145 Calories")
    ]
    
    
    // MARK: - UI
    var body: some View {
        VStack(spacing: 0) {
            
            // BACK BUTTON HEADER
           
            
            VStack(alignment: .leading, spacing: 12) {
                Text("Choose your diet plan")
                    .font(.headline)
                    .padding(.leading)
                
                // TABS
                HStack(spacing: 0) {
                    ForEach(tabs, id: \.self) { tab in
                        Button(action: { selectedTab = tab }) {
                            Text(tab)
                                .font(.system(size: 15, weight: .medium))
                                .padding(.vertical, 10)
                                .frame(maxWidth: .infinity)
                                .background(selectedTab == tab ?
                                    Color(hexCode: "00BFA6") : Color.white)
                                .foregroundColor(selectedTab == tab ? .white : .black)
                        }
                    }
                }
                .background(Color(.systemGray5))
                .cornerRadius(10)
            }
            .padding(.top, 10)
            
            
            // FOOD LIST
            ScrollView {
                VStack(spacing: 14) {
                    ForEach(currentList()) { item in
                        foodRow(item)
                    }
                }
                .padding()
                .background(Color(.systemGray5))
            }
        }
        .background(Color.white)
        //.ignoresSafeArea(edges: .top)
    }
    
    
    // MARK: - SELECT LIST BASED ON TAB
    func currentList() -> [FoodItem] {
        switch selectedTab {
        case "Veg": return vegList
        case "Non-Veg": return nonVegList
        case "Nuts": return nutsList
        case "Dairy": return dairyList
        default: return []
        }
    }
    
    
    // MARK: - ROW UI
    func foodRow(_ item: FoodItem) -> some View {
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                Text(item.name)
                    .font(.headline)
                Text(item.serving)
                    .font(.caption)
                    .foregroundColor(.gray)
            }
            Spacer()
            Text(item.calories)
                .font(.subheadline)
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(15)
    }
}


// MARK: - SAFEST COLOR EXTENSION
extension Color {
    init(hexCode: String) {
        var clean = hexCode.trimmingCharacters(in: .whitespacesAndNewlines)
        if clean.hasPrefix("#") { clean.removeFirst() }
        
        var rgb: UInt64 = 0
        Scanner(string: clean).scanHexInt64(&rgb)
        
        self.init(
            red: Double((rgb >> 16) & 0xFF) / 255,
            green: Double((rgb >> 8) & 0xFF) / 255,
            blue: Double(rgb & 0xFF) / 255
        )
    }
}

struct DietPlanPage_Previews: PreviewProvider {
    static var previews: some View {
        DietPlanPage()
    }
}

