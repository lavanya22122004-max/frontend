import SwiftUI

struct DoctorDashboardUpdated: View {
    @Binding var path: NavigationPath

    let teal = Color(red: 0/255, green: 191/255, blue: 166/255)

    struct Patient: Identifiable {
        let id = UUID()
        let name: String
        let status: String
        let daysAgo: String
        let color: Color
    }

    let patients: [Patient] = [
        Patient(name: "Sarah Johnson", status: "Moderate", daysAgo: "2 days ago", color: .orange),
        Patient(name: "Emma Wilson", status: "Vital", daysAgo: "5 days ago", color: .red),
        Patient(name: "Olivia Brown", status: "Stable", daysAgo: "1 week ago", color: .green)
    ]

    var body: some View {

        ScrollView {
            VStack(spacing: 25) {

                // HEADER
                VStack(alignment: .leading, spacing: 10) {
                    HStack {
                        VStack(alignment: .leading, spacing: 6) {
                            Text("Welcome Back, Dr.")
                                .foregroundColor(.white.opacity(0.8))

                            Text("Amanda Roberts")
                                .font(.title2.bold())
                                .foregroundColor(.white)
                        }

                        Spacer()

                        Button(action: {
                            path.append(AppRoute .notification)
                           
                        }) {
                            Image(systemName: "bell.badge.fill")
                                .font(.title2)
                                .foregroundColor(teal)
                                .padding(8)
                                .background(Color.white)
                                .clipShape(Circle())
                        }

                        Button(action: {
                            path.append(AppRoute .doclogout)
                        }) {
                            Image(systemName: "rectangle.portrait.and.arrow.right")
                                .font(.title2)
                                .foregroundColor(teal)
                                .padding(8)
                                .background(Color.white)
                                .clipShape(Circle())
                        }
                    }
                }
                .padding()
                .background(teal)
                .cornerRadius(20)
                .padding(.horizontal)

                // QUICK ACCESS
                VStack(alignment: .leading, spacing: 12) {

                    Text("Quick Access")
                        .font(.headline)
                        .padding(.horizontal)

                    HStack(spacing: 14) {
                        quickAccessButton(title: "View Reports", icon: "doc.text.fill") {
                            path.append(AppRoute.viewreport)
                        }
                        quickAccessButton(title: "HB Assessment View", icon: "drop.fill") {
                            path.append(
                                AppRoute.doctorAnemiaForm(
                                    hbLevel: "10.5",
                                    bloodTransfusion: false,
                                    bleedingDisorder: true,
                                    mcv: "70",
                                    mch: "23",
                                    mchc: "30",
                                    rdw: "14",
                                    mentzerLevel: "12",
                                    ironDeficiency: true,
                                    ironResult: "Low",
                                    doctorNote: "Take iron tablets"
                                )
                            )
                        }
                    }
                    .padding(.horizontal)

                    HStack(spacing: 14) {
                        quickAccessButton(title: "BP Assessment View", icon: "heart.text.square.fill") {
                            path.append(
                                AppRoute.bpview(
                                    bpRange: "140/90",
                                    headache: true,
                                    swelling: false,
                                    visionIssue: true,
                                    systolic: "140",
                                    diastolic: "90"
                                )
                            )
                        }

                        quickAccessButton(title: "Consult", icon: "bubble.left.and.bubble.right.fill") {
                            path.append(AppRoute.doctorConsult(userName: "Doctor"))
                        }
                    }
                    .padding(.horizontal)
                }

                // PATIENT LIST
                VStack(alignment: .leading, spacing: 12) {
                    Text("My Patients")
                        .font(.headline)
                        .padding(.horizontal)

                    ForEach(patients) { p in
                        patientRow(patient: p)
                    }
                }
                .padding(.horizontal)
            }
        }
        .background(
            LinearGradient(colors: [.white, teal.opacity(0.06)],
                           startPoint: .top,
                           endPoint: .bottom)
                .ignoresSafeArea()
        )
    }

    // BUTTON COMPONENT
    func quickAccessButton(title: String, icon: String, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            VStack(spacing: 10) {
                Image(systemName: icon)
                    .font(.title2)
                    .foregroundColor(teal)
                    .padding(12)
                    .background(teal.opacity(0.2))
                    .clipShape(Circle())

                Text(title)
                    .foregroundColor(.black)
            }
            .frame(width: 150, height: 110)
            .background(.white)
            .cornerRadius(15)
            .shadow(color: .black.opacity(0.06), radius: 6)
        }
    }

    // PATIENT ROW COMPONENT
    func patientRow(patient: Patient) -> some View {
        HStack(spacing: 14) {
            Circle()
                .fill(patient.color)
                .frame(width: 40, height: 40)
                .overlay(
                    Text(String(patient.name.prefix(1)))
                        .foregroundColor(.white)
                        .font(.headline)
                )
            VStack(alignment: .leading) {
                Text(patient.name).font(.headline)
                Text(patient.status).font(.caption).foregroundColor(.gray)
            }

            Spacer()

            Text(patient.daysAgo)
                .font(.caption)
                .foregroundColor(.gray)
        }
        .padding()
        .background(.white)
        .cornerRadius(15)
        .shadow(radius: 4)
    }
}
