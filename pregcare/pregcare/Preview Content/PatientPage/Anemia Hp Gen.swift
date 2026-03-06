import SwiftUI

// ======================================================
// MARK: MAIN SCREEN – Awareness Categories
// ======================================================

struct AwarenessHomeView: View {
@Binding var path: NavigationPath

    
    let teal = Color(red: 0/255, green: 191/255, blue: 166/255)
    
    var body: some View {
        NavigationStack {
            ScrollView(showsIndicators: false) {
                
                VStack(spacing: 25) {
                    
                    // MAIN HEADER
                    ZStack(alignment: .leading) {
                        LinearGradient(colors: [teal.opacity(0.90), teal.opacity(0.55)],
                                       startPoint: .topLeading,
                                       endPoint: .bottomTrailing)
                            .frame(height: 170)
                            .cornerRadius(22)
                        
                        VStack(alignment: .leading, spacing: 6) {
                            Text("Pregnancy Awareness")
                                .font(.largeTitle.bold())
                                .foregroundColor(.white)
                            Text("Learn • Understand • Stay Safe")
                                .foregroundColor(.white.opacity(0.95))
                        }
                        .padding(.leading, 22)
                    }
                    .padding(.horizontal)
                    
                    
                    // CATEGORY CARDS
                    VStack(spacing: 20) {
                        
                        // ANEMIA PAGE
                        NavigationLink(destination: AnemiaInfoView(path:$path)) {
                            topicCard(title: "Anemia",
                                      subtitle: "Symptoms • Causes • Tips",
                                      icon: "drop.fill",
                                      color: .red)
                        }
                        
                        // HYPERTENSION PAGE
                        NavigationLink(destination: HypertensionInfoView(path:$path)) {
                        topicCard(title: "Hypertension",
                                      subtitle: "BP Issues • Risks • Tips",
                                      icon: "heart.fill",
                                      color: .blue)
                        }
                        
                        // GENERAL PROBLEMS
                        NavigationLink(destination: GeneralIssuesInfoView(path:$path)) {
                            topicCard(title: "General Issues",
                                      subtitle: "Pregnancy Common Problems",
                                      icon: "exclamationmark.triangle.fill",
                                      color: .orange)
                        }
                        
                        // AWARENESS (SEPARATE TOPIC)
                        NavigationLink(destination: AwarenessMainView(path:$path)) {
                            topicCard(title: "Awareness Topics",
                                      subtitle: "Separate Awareness Info",
                                      icon: "lightbulb.fill",
                                      color: .purple)
                        }
                        
                        // NUTRITION PAGE
                        NavigationLink(destination: NutritionInfoView(path:$path)) {
                            topicCard(title: "Nutrition Benefits",
                                      subtitle: "Healthy Foods for Pregnancy",
                                      icon: "leaf.fill",
                                      color: .green)
                        }
                        
                    }
                    .padding(.horizontal)
                }
                .padding(.top, 10)
            }
            .background(
                LinearGradient(colors: [.white, teal.opacity(0.12)],
                               startPoint: .top, endPoint: .bottom)
            )
        }
    }
}


// REUSABLE TOPIC CARD
func topicCard(title: String, subtitle: String, icon: String, color: Color) -> some View {
    HStack(spacing: 18) {
        ZStack {
            RoundedRectangle(cornerRadius: 16)
                .fill(color.opacity(0.2))
                .frame(width: 65, height: 65)
            Image(systemName: icon)
                .font(.system(size: 26))
                .foregroundColor(color)
        }
        
        VStack(alignment: .leading, spacing: 4) {
            Text(title).font(.headline)
            Text(subtitle).font(.subheadline).foregroundColor(.gray)
        }
        
      Spacer()
        Image(systemName: "chevron.right").foregroundColor(.gray)
    }
    .padding()
    .background(Color.white)
    .cornerRadius(18)
    .shadow(color: .black.opacity(0.07), radius: 5)
}






// ======================================================
// MARK: ANEMIA PAGE
// ======================================================

struct AnemiaInfoView: View {
    @Binding var path: NavigationPath
    @Environment(\.dismiss) var dismiss

    let teal = Color(red: 0/255, green: 191/255, blue: 166/255)

    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(spacing: 25) {

                // BACK BUTTON
                BackButtonView(teal: teal, dismiss: dismiss)

                // TITLE + ICON HEADER
                HStack(spacing: 16) {
                    ZStack {
                        RoundedRectangle(cornerRadius: 18)
                            .fill(Color.red.opacity(0.15))
                            .frame(width: 65, height: 65)

                        Image(systemName: "drop.fill")
                            .foregroundColor(.red)
                            .font(.system(size: 28, weight: .semibold))
                    }

                    VStack(alignment: .leading, spacing: 4) {
                        Text("Anemia")
                            .font(.title.bold())
                            .foregroundColor(.black)

                        Text("Understanding Hemoglobin Levels")
                            .font(.subheadline)
                            .foregroundColor(.gray)
                    }

                    Spacer()
                }
                .padding(.horizontal)

                // INFO CARDS
                anemiaCard(
                    title: "What is Anemia?",
                    content:
                    "A condition where hemoglobin level becomes low, reducing oxygen supply to the mother and baby, leading to tiredness and weakness."
                )

                anemiaCard(
                    title: "Causes",
                    content: """
• Iron deficiency  
• Poor diet intake  
• Low folic acid  
• Frequent vomiting  
• Low nutrient absorption
"""
                )

                anemiaCard(
                    title: "Symptoms",
                    content: """
• Fatigue & weakness  
• Pale skin  
• Dizziness  
• Shortness of breath  
• Fast heartbeat
"""
                )

                anemiaCard(
                    title: "Health Tips",
                    content: """
• Eat iron-rich foods  
• Take iron + folic acid supplements  
• Avoid tea/coffee after meals  
• Add Vitamin C foods to improve absorption  
• Regular antenatal checkups
"""
                )

                Spacer().frame(height: 20)
            }
            .padding(.top, 10)
        }
        .background(
            LinearGradient(
                colors: [
                    Color.white,
                    teal.opacity(0.05),
                    teal.opacity(0.10)
                ],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()
        )
        .navigationBarBackButtonHidden(true)
    }
}



// BEAUTIFUL CARD UI
func anemiaCard(title: String, content: String) -> some View {
    VStack(alignment: .leading, spacing: 10) {

        Text(title)
            .font(.headline)
            .foregroundColor(.black)

        Text(content)
            .font(.body)
            .foregroundColor(.gray)
            .lineSpacing(4)
    }
    .padding()
    .background(Color.white)
    .cornerRadius(18)
    .shadow(color: .black.opacity(0.08), radius: 6, x: 0, y: 3)
    .padding(.horizontal)
}

// ======================================================
// MARK: HYPERTENSION PAGE
// ======================================================
struct HypertensionInfoView: View {
    @Binding var path: NavigationPath
    @Environment(\.dismiss) var dismiss

    let teal = Color(red: 0/255, green: 191/255, blue: 166/255)

    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(spacing: 25) {

                // BACK BUTTON
                BackButtonView(teal: teal, dismiss: dismiss)

                // HEADER WITH ICON + TITLE
                HStack(spacing: 16) {
                    ZStack {
                        RoundedRectangle(cornerRadius: 18)
                            .fill(Color.blue.opacity(0.15))
                            .frame(width: 65, height: 65)

                        Image(systemName: "heart.fill")
                            .foregroundColor(.blue)
                            .font(.system(size: 28, weight: .semibold))
                    }

                    VStack(alignment: .leading, spacing: 4) {
                        Text("Hypertension")
                            .font(.title.bold())
                            .foregroundColor(.black)

                        Text("Blood Pressure During Pregnancy")
                            .font(.subheadline)
                            .foregroundColor(.gray)
                    }

                    Spacer()
                }
                .padding(.horizontal)

                // INFORMATION CARDS
                hypertensionCard(
                    title: "What is Hypertension?",
                    content:
                    "Hypertension is high blood pressure during pregnancy. If untreated, it can cause serious complications for both mother and baby."
                )

                hypertensionCard(
                    title: "Causes",
                    content: """
• Stress  
• Overweight  
• Family history  
• Poor diet habits  
• Lack of physical activity
"""
                )

                hypertensionCard(
                    title: "Symptoms",
                    content: """
• Severe headache  
• Swelling in face or hands  
• Blurred or altered vision  
• Chest discomfort  
• Shortness of breath
"""
                )

                hypertensionCard(
                    title: "Tips & Prevention",
                    content: """
• Reduce salt intake  
• Drink plenty of water  
• Practice light yoga or walking  
• Monitor blood pressure regularly  
• Avoid stress and get good sleep
"""
                )

                Spacer().frame(height: 20)
            }
            .padding(.top, 10)
        }
        .background(
            LinearGradient(
                colors: [
                    Color.white,
                    teal.opacity(0.05),
                    teal.opacity(0.10)
                ],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()
        )
        .navigationBarBackButtonHidden(true)
    }
}



// BEAUTIFUL CARD UI (Same as Anemia)
func hypertensionCard(title: String, content: String) -> some View {
    VStack(alignment: .leading, spacing: 10) {

        Text(title)
            .font(.headline)
            .foregroundColor(.black)

        Text(content)
            .font(.body)
            .foregroundColor(.gray)
            .lineSpacing(4)
    }
    .padding()
    .background(Color.white)
    .cornerRadius(18)
    .shadow(color: .black.opacity(0.08), radius: 6, x: 0, y: 3)
    .padding(.horizontal)
}

// ======================================================
// MARK: GENERAL ISSUES PAGE
// ======================================================

struct GeneralIssuesInfoView: View {
    @Binding var path: NavigationPath

    @Environment(\.dismiss) var dismiss
    let teal = Color(red: 0/255, green: 191/255, blue: 166/255)

    var body: some View {
        ScrollView {
            VStack(spacing: 22) {
                
                BackButtonView(teal: teal, dismiss: dismiss)
                
                header("General Issues", icon: "exclamationmark.triangle.fill", color: .orange)
                
                infoSection(title: "Common Problems",
                            content: """
• Vomiting  
• Heartburn  
• Back pain  
• Leg cramps  
• Sleep issues
""")
                
                infoSection(title: "Causes",
                            content: """
• Hormonal changes  
• Low hydration  
• Poor posture  
• Nutritional imbalance
""")
                
                infoSection(title: "Tips",
                            content: """
• Drink more water  
• Eat small frequent meals  
• Walk daily  
• Rest properly
""")
            }
            .padding()
        }
        .background(globalBG)
        .navigationBarBackButtonHidden(true)
    }
}



// ======================================================
// MARK: AWARENESS (SEPARATE TOPIC)
// ======================================================
struct AwarenessMainView: View {
    @Binding var path: NavigationPath
    @Environment(\.dismiss) var dismiss

    let teal = Color(red: 0/255, green: 191/255, blue: 166/255)

    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(spacing: 25) {

                // BACK BUTTON
                BackButtonView(teal: teal, dismiss: dismiss)

                // HEADER WITH ICON + TITLE
                HStack(spacing: 16) {
                    ZStack {
                        RoundedRectangle(cornerRadius: 18)
                            .fill(Color.purple.opacity(0.18))
                            .frame(width: 65, height: 65)

                        Image(systemName: "lightbulb.fill")
                            .foregroundColor(.purple)
                            .font(.system(size: 28, weight: .semibold))
                    }

                    VStack(alignment: .leading, spacing: 4) {
                        Text("Awareness Topics")
                            .font(.title.bold())
                            .foregroundColor(.black)

                        Text("Important knowledge for pregnancy")
                            .font(.subheadline)
                            .foregroundColor(.gray)
                    }

                    Spacer()
                }
                .padding(.horizontal)

                // WHY AWARENESS CARD
                awarenessCard(
                    title: "Why Awareness Is Important?",
                    content:
                    """
Awareness helps pregnant women identify early symptoms of anemia, hypertension, and other complications. Early understanding prevents risks.
"""
                )

                // BENEFITS CARD
                awarenessCard(
                    title: "Benefits of Awareness",
                    content:
                    """
• Early detection of complications  
• Prevents pregnancy risks  
• Better pregnancy outcomes  
• Reduces stress & anxiety  
• Helps mothers stay informed
"""
                )

                // CONDITIONS CARD
                awarenessCard(
                    title: "Awareness Covers These Conditions:",
                    content:
                    """
• **Anemia Awareness** – Identify signs of tiredness, pale skin, dizziness.  
• **Hypertension Awareness** – Understand BP warning signs and risks.  
• **General Issues Awareness** – Learn about vomiting, back pain, heartburn, and more.  
• **Nutrition Awareness** – Know what foods support baby's growth.
"""
                )

                Spacer().frame(height: 20)
            }
            .padding(.top, 10)
        }
        .background(
            LinearGradient(
                colors: [
                    Color.white,
                    teal.opacity(0.08),
                    teal.opacity(0.15)
                ],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()
        )
        .navigationBarBackButtonHidden(true)
    }
}


// BEAUTIFUL AWARENESS CARD UI
func awarenessCard(title: String, content: String) -> some View {
    VStack(alignment: .leading, spacing: 10) {

        Text(title)
            .font(.headline)
            .foregroundColor(.black)

        Text(content)
            .font(.body)
            .foregroundColor(.gray)
            .lineSpacing(4)
    }
    .padding()
    .background(Color.white)
    .cornerRadius(18)
    .shadow(color: .black.opacity(0.08), radius: 6, x: 0, y: 3)
    .padding(.horizontal)
}

// ======================================================
// MARK: NUTRITION PAGE
// ======================================================

struct NutritionInfoView: View {
    @Binding var path: NavigationPath
    @Environment(\.dismiss) var dismiss

    let teal = Color(red: 0/255, green: 191/255, blue: 166/255)

    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(spacing: 25) {
                
                // BACK BUTTON
                BackButtonView(teal: teal, dismiss: dismiss)

                // HEADER WITH ICON + TITLE
                HStack(spacing: 16) {
                    ZStack {
                        RoundedRectangle(cornerRadius: 18)
                            .fill(Color.green.opacity(0.18))
                            .frame(width: 65, height: 65)

                        Image(systemName: "leaf.fill")
                            .foregroundColor(.green)
                            .font(.system(size: 28, weight: .semibold))
                    }

                    VStack(alignment: .leading, spacing: 4) {
                        Text("Nutrition Benefits")
                            .font(.title.bold())
                            .foregroundColor(.black)

                        Text("Eat healthy • Stay healthy")
                            .font(.subheadline)
                            .foregroundColor(.gray)
                    }

                    Spacer()
                }
                .padding(.horizontal)

                // WHAT IS NUTRITION IMPORTANCE
                nutritionCard(
                    title: "Why Nutrition Is Important?",
                    content:
                    """
Good nutrition supports baby’s growth, prevents anemia, boosts immunity, and keeps the mother energetic throughout pregnancy.
"""
                )

                // RECOMMENDED FOODS
                nutritionCard(
                    title: "Recommended Foods",
                    content:
                    """
• Leafy green vegetables  
• Fresh fruits  
• Whole grains  
• Milk, eggs & proteins  
• Iron & folic acid rich foods  
• Vitamin C rich foods  
• Nuts and seeds  
• Adequate water intake
"""
                )

                // FOODS TO AVOID
                nutritionCard(
                    title: "Foods to Avoid",
                    content:
                    """
• Junk & processed foods  
• Too much caffeine  
• High-salt foods  
• Raw or undercooked meat  
• Sugary drinks  
• Packed/processed snacks  
• Excess spicy foods
"""
                )

                Spacer().frame(height: 20)
            }
            .padding(.top, 10)
        }
        .background(
            LinearGradient(
                colors: [
                    Color.white,
                    teal.opacity(0.08),
                    teal.opacity(0.15)
                ],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()
        )
        .navigationBarBackButtonHidden(true)
    }
}


// REUSABLE CARD UI
func nutritionCard(title: String, content: String) -> some View {
    VStack(alignment: .leading, spacing: 10) {

        Text(title)
            .font(.headline)
            .foregroundColor(.black)

        Text(content)
            .font(.body)
            .foregroundColor(.gray)
            .lineSpacing(4)
    }
    .padding()
    .background(Color.white)
    .cornerRadius(18)
    .shadow(color: .black.opacity(0.08), radius: 6, x: 0, y: 3)
    .padding(.horizontal)
}


// ======================================================
// GLOBAL COMPONENTS
// ======================================================

let globalBG = LinearGradient(
    colors: [.white, Color.teal.opacity(0.08)],
    startPoint: .top,
    endPoint: .bottom
)

struct BackButtonView: View {
    let teal: Color
    let dismiss: DismissAction
    
    var body: some View {
        HStack {
            Button(action: { dismiss() }) {
                HStack {
                    Image(systemName: "chevron.left")
                        .font(.headline)
                        .foregroundColor(teal)
                    Text("Back")
                        .foregroundColor(teal)
                        .font(.headline)
                }
                .padding(.horizontal, 12)
                .padding(.vertical, 8)
                .background(Color.white)
                .cornerRadius(10)
                .shadow(radius: 3)
            }
            Spacer()
        }
    }
}

func header(_ title: String, icon: String, color: Color) -> some View {
    HStack(spacing: 14) {
        ZStack {
            RoundedRectangle(cornerRadius: 14)
                .fill(color.opacity(0.2))
                .frame(width: 60, height: 60)
            Image(systemName: icon)
                .font(.system(size: 26))
                .foregroundColor(color)
        }
        Text(title).font(.title2.bold())
        Spacer()
    }
}

func infoSection(title: String, content: String) -> some View {
    VStack(alignment: .leading, spacing: 6) {
        Text(title)
            .font(.headline)
        
        Text(content)
            .font(.body)
            .foregroundColor(.gray)
    }
    .padding()
    .background(Color.green)
    .cornerRadius(16)
    .shadow(radius: 4)
}



//#Preview {
//    AwarenessHomeView()
//}
//
