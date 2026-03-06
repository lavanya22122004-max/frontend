import SwiftUI

struct DoctorConsultResponseView: View {
    @Binding var path:NavigationPath
    
    // Teal green theme (#00BFA6)
    private let teal = Color(red: 0/255, green: 191/255, blue: 166/255)
    
    @Environment(\.dismiss) var dismiss
    
    @State private var messageText: String = ""
    
    // Sample chat messages
    @State private var messages: [DoctorChatMessage] = [
        DoctorChatMessage(text: "Good morning, Doctor. I’ve had headaches and swelling in my feet.", isFromDoctor: false),
        DoctorChatMessage(text: "Thanks for reaching out. Since when are you feeling this?", isFromDoctor: true),
        DoctorChatMessage(text: "For the last 3 days, especially in the evening.", isFromDoctor: false)
    ]
    
    var body: some View {
        ZStack {
            // BACKGROUND
            LinearGradient(colors: [.white, teal.opacity(0.06)],
                           startPoint: .top,
                           endPoint: .bottom)
                .ignoresSafeArea()
            
            VStack(spacing: 0) {
                
                // MARK: - HEADER
                header
                
                // MARK: - CHAT LIST
                chatList
                
                // MARK: - INPUT BAR
                inputBar
            }
        }
    }
    
    // MARK: HEADER
    var header: some View {
        HStack(spacing: 10) {
            Button(action: { dismiss() }) {
                HStack(spacing: 4) {
//                    Image(systemName: "chevron.left")
//                        .foregroundColor(teal)
//                    Text("Back")
//                        .foregroundColor(teal)
                }
            }
            
            Spacer()
            
            VStack(spacing: 2) {
                Text("Dr. Amanda Roberts")
                    .font(.headline)
                Text("Consulting: Elizabeth Clark")
                    .font(.caption)
                    .foregroundColor(.gray)
            }
            
            Spacer()
            
            Image(systemName: "stethoscope.circle.fill")
                .resizable()
                .frame(width: 34, height: 34)
                .foregroundColor(teal)
        }
        .padding()
        .background(Color.white)
        .shadow(color: .black.opacity(0.05), radius: 3, x: 0, y: 2)
    }
    
    // MARK: CHAT LIST
    var chatList: some View {
        ScrollViewReader { proxy in
            ScrollView {
                VStack(alignment: .leading, spacing: 14) {
                    
                    Text("Elizabeth Clark")
                        .font(.title3.bold())
                        .padding(.horizontal)
                        .padding(.top, 10)
                    
                    ForEach(messages) { msg in
                        DoctorChatBubble(message: msg, teal: teal)
                            .id(msg.id)
                    }
                    
                    // Quick suggestions for doctor
                    HStack(spacing: 10) {
                        suggestionButton("Suggest BP check")
                        suggestionButton("Ask about diet")
                    }
                    .padding(.horizontal)
                    .padding(.bottom, 10)
                }
            }
            .onChange(of: messages.count) { _ in
                // scroll to bottom when message added
                if let last = messages.last?.id {
                    DispatchQueue.main.async {
                        proxy.scrollTo(last, anchor: .bottom)
                    }
                }
            }
        }
    }
    
    // MARK: INPUT BAR
    var inputBar: some View {
        HStack(spacing: 10) {
            
            TextField("Type your reply…", text: $messageText, axis: .vertical)
                .textFieldStyle(.plain)
                .lineLimit(1...4)
                .padding(10)
                .background(Color(.systemGray6))
                .cornerRadius(18)
            
            Button(action: sendMessage) {
                Image(systemName: "paperplane.fill")
                    .foregroundColor(.white)
                    .padding(10)
                    .background(teal)
                    .clipShape(Circle())
            }
        }
        .padding(.horizontal)
        .padding(.vertical, 8)
        .background(Color.white)
        .shadow(color: .black.opacity(0.05), radius: 3, x: 0, y: -1)
    }
    
    // MARK: SUGGESTION BUTTON
    func suggestionButton(_ title: String) -> some View {
        Button(action: {
            // insert text quickly into message box
            if messageText.isEmpty {
                messageText = title
            } else {
                messageText += " " + title
            }
        }) {
            Text(title)
                .font(.caption)
                .padding(.horizontal, 10)
                .padding(.vertical, 6)
                .background(teal.opacity(0.12))
                .foregroundColor(teal)
                .cornerRadius(14)
        }
    }
    
    // MARK: SEND MESSAGE
    func sendMessage() {
        guard !messageText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else { return }
        
        messages.append(DoctorChatMessage(text: messageText, isFromDoctor: true))
        messageText = ""
    }
}


// MARK: - DATA MODEL
struct DoctorChatMessage: Identifiable {
    let id = UUID()
    var text: String
    var isFromDoctor: Bool     // true = doctor, false = patient
}


// MARK: - CHAT BUBBLE VIEW
struct DoctorChatBubble: View {
    
    let message: DoctorChatMessage
    let teal: Color
    
    var body: some View {
        HStack {
            if message.isFromDoctor {
                Spacer()
                bubble(text: message.text,
                       background: teal,
                       textColor: .white,
                       alignment: .trailing)
            } else {
                bubble(text: message.text,
                       background: Color(.systemGray5),
                       textColor: .black,
                       alignment: .leading)
                Spacer()
            }
        }
        .padding(.horizontal)
    }
    
    func bubble(text: String,
                background: Color,
                textColor: Color,
                alignment: Alignment) -> some View {
        Text(text)
            .padding(12)
            .foregroundColor(textColor)
            .background(background)
            .cornerRadius(16)
            .frame(maxWidth: 260, alignment: alignment)
    }
}

//
//// MARK: - PREVIEW
//#Preview {
//    DoctorConsultResponseView()
//}
//
