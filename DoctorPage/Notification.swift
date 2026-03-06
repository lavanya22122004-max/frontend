import SwiftUI

struct NotificationPage: View {
    @Binding var path: NavigationPath
    @Environment(\.dismiss) var dismiss

    let teal = Color(red: 0/255, green: 191/255, blue: 166/255)

    // SAMPLE NOTIFICATIONS
    let notifications = [
        ("New Report Uploaded", "Sarah Johnson uploaded a new medical report."),
        ("High BP Alert", "Emma Wilson recorded a high BP value."),
        ("Upcoming Appointment", "Your next consultation is in 2 hours."),
        ("Low Hemoglobin Alert", "Mia Garcia Hb value is low.")
    ]

    var body: some View {
        VStack(spacing: 0) {

            // HEADER
            HStack {
//                Button(action: { dismiss() }) {
//                    Image(systemName: "chevron.left")
//                        .foregroundColor(teal)
//                        .font(.headline)
//                }

                Text("Notifications")
                    .font(.title2.bold())
                    .foregroundColor(.black)

                Spacer()
            }
            .padding()
            .background(Color.white.shadow(radius: 2))

            ScrollView {
                VStack(spacing: 16) {
                    ForEach(notifications, id: \.0) { item in
                        notificationCard(title: item.0, message: item.1)
                    }
                }
                .padding()
            }
        }
        .background(
            LinearGradient(colors: [.white, teal.opacity(0.08)],
                           startPoint: .top,
                           endPoint: .bottom)
                .ignoresSafeArea()
        )
    }

    func notificationCard(title: String, message: String) -> some View {
        VStack(alignment: .leading, spacing: 6) {

            Text(title)
                .font(.headline)
                .foregroundColor(.black)

            Text(message)
                .font(.subheadline)
                .foregroundColor(.gray)

        }
        .padding()
        .background(Color.white)
        .cornerRadius(15)
        .shadow(color: .black.opacity(0.06), radius: 5)
    }
}
