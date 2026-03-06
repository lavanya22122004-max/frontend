import SwiftUI

// ===============================================================
// MARK: MODELS
// ===============================================================

struct ChatUser: Identifiable {
    let id = UUID()
    let name: String
    var lastMessage: String
    var time: String
    var unreadCount: Int
}

struct ChatMessage: Identifiable {
    let id = UUID()
    let text: String
    let isDoctor: Bool
    let time: String
    var seen: Bool
}

// ===============================================================
// MARK: INBOX PAGE
// ===============================================================

struct DoctorInboxView: View {
    @Binding var path:NavigationPath
    
    let teal = Color(red: 0/255, green: 191/255, blue: 166/255)
    
    @State private var chatUsers: [ChatUser] = [
        ChatUser(name: "Sarah",   lastMessage: "Thank you doctor!",     time: "10:45 AM", unreadCount: 2),
        ChatUser(name: "Priya",   lastMessage: "I uploaded my report",  time: "9:10 AM",  unreadCount: 0),
        ChatUser(name: "Lakshmi", lastMessage: "Feeling much better",   time: "Yesterday",unreadCount: 0)
    ]
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                
                // HEADER
                HStack {
                    Text("Consultation Inbox")
                        .font(.title2.bold())
                    Spacer()
                }
                .padding()
                .background(teal.opacity(0.1))
                
                // CHAT LIST
                List {
                    ForEach(chatUsers.indices, id: \.self) { index in
                        NavigationLink(destination: DoctorChatView(path: $path, userName: chatUsers[index].name)) {
                            inboxRow(user: chatUsers[index])
                        }
                    }
                }
                .listStyle(.plain)
            }
        }
    }
    
    func inboxRow(user: ChatUser) -> some View {
        HStack {
            Circle()
                .fill(teal.opacity(0.2))
                .frame(width: 50, height: 50)
                .overlay(
                    Text(String(user.name.prefix(1)))
                        .font(.headline)
                        .foregroundColor(teal)
                )
            
            VStack(alignment: .leading, spacing: 4) {
                Text(user.name)
                    .font(.headline)
                Text(user.lastMessage)
                    .font(.subheadline)
                    .foregroundColor(.gray)
                    .lineLimit(1)
            }
            
            Spacer()
            
            VStack(spacing: 8) {
                Text(user.time)
                    .font(.caption)
                    .foregroundColor(.gray)
                
                if user.unreadCount > 0 {
                    Circle()
                        .fill(teal)
                        .frame(width: 22, height: 22)
                        .overlay(
                            Text("\(user.unreadCount)")
                                .font(.caption)
                                .foregroundColor(.white)
                        )
                }
            }
        }
        .padding(.vertical, 8)
    }
}

// ===============================================================
// MARK: CHAT PAGE (ALIGNMENT FIXED + TYPING + SEEN)
// ===============================================================

struct DoctorChatView: View {
    
    @Binding var path:NavigationPath
    
    @Environment(\.dismiss) var dismiss
    
    let teal = Color(red: 0/255, green: 191/255, blue: 166/255)
    let userName: String
    
    @State private var messageText = ""
    @State private var isTyping = false
    
    @State private var messages: [ChatMessage] = [
        ChatMessage(text: "Hello, how can I help you?", isDoctor: true,  time: "10:30 AM", seen: true),
        ChatMessage(text: "I feel dizzy and weak.",      isDoctor: false, time: "10:31 AM", seen: true)
    ]
    
    var body: some View {
        VStack(spacing: 0) {
            
            // HEADER (like WhatsApp)
            HStack(spacing: 10) {
//                Button(action: { dismiss() }) {
//                    Text("Back")
//                        .foregroundColor(teal)
//                }
//                
                Circle()
                    .fill(teal.opacity(0.2))
                    .frame(width: 36, height: 36)
                    .overlay(
                        Text(String(userName.prefix(1)))
                            .foregroundColor(teal)
                            .font(.headline)
                    )
                
                VStack(alignment: .leading, spacing: 2) {
                    Text(userName)
                        .font(.headline)
                    HStack(spacing: 4) {
                        Circle().fill(.green).frame(width: 8, height: 8)
                        Text("Online")
                            .font(.caption)
                            .foregroundColor(.green)
                    }
                }
                
                Spacer()
            }
            .padding(.horizontal)
            .padding(.top, 8)
            
            Divider()
            
            // CHAT AREA
            ScrollViewReader { proxy in
                ScrollView {
                    VStack(spacing: 12) {
                        ForEach(messages) { msg in
                            chatRow(msg)
                                .id(msg.id)
                        }
                        
                        // typing indicator
                        if isTyping {
                            HStack {
                                typingIndicator
                                Spacer()
                            }
                            .frame(maxWidth: .infinity, alignment: .leading)
                        }
                    }
                    .padding(.top, 12)
                    .padding(.horizontal, 12)
                }
                .onChange(of: messages.count) { _ in
                    scrollToBottom(proxy)
                }
            }
            
            // INPUT AREA
            HStack(spacing: 10) {
                TextField("Type a message…", text: $messageText)
                    .padding(10)
                    .background(Color(.systemGray6))
                    .cornerRadius(20)
                
                Button(action: sendMessage) {
                    Image(systemName: "paperplane.fill")
                        .padding(10)
                        .background(teal)
                        .foregroundColor(.white)
                        .cornerRadius(20)
                }
            }
            .padding()
            .background(Color.white)
        }
        .background(
            LinearGradient(colors: [.white, teal.opacity(0.06)],
                           startPoint: .top,
                           endPoint: .bottom)
        )
    }
    
    // MARK: - ROW WITH CORRECT ALIGNMENT
    func chatRow(_ msg: ChatMessage) -> some View {
        HStack {
            if msg.isDoctor {
                bubbleView(msg)
                Spacer()
            } else {
                Spacer()
                bubbleView(msg)
            }
        }
        // give full width so both sides line up symmetrically
        .frame(maxWidth: .infinity, alignment: msg.isDoctor ? .leading : .trailing)
        .padding(.horizontal, 2)   // small extra padding from screen edge
    }
    
    // MARK: - BUBBLE VIEW
    func bubbleView(_ msg: ChatMessage) -> some View {
        VStack(alignment: msg.isDoctor ? .leading : .trailing, spacing: 4) {
            Text(msg.text)
                .padding(10)
                .background(msg.isDoctor ? Color(.systemGray5) : teal)
                .foregroundColor(msg.isDoctor ? .black : .white)
                .cornerRadius(16)
            
            HStack(spacing: 4) {
                Text(msg.time)
                    .font(.caption2)
                    .foregroundColor(.gray)
                
                if !msg.isDoctor {
                    Image(systemName: msg.seen ? "checkmark.circle.fill" : "checkmark.circle")
                        .font(.caption2)
                        .foregroundColor(msg.seen ? .blue : .gray)
                }
            }
        }
        .frame(maxWidth: UIScreen.main.bounds.width * 0.7,
               alignment: msg.isDoctor ? .leading : .trailing)
    }
    
    // MARK: - TYPING INDICATOR
    var typingIndicator: some View {
        HStack(spacing: 5) {
            Circle().fill(.gray).frame(width: 8, height: 8)
            Circle().fill(.gray).frame(width: 8, height: 8)
            Circle().fill(.gray).frame(width: 8, height: 8)
        }
        .padding(8)
        .background(Color(.systemGray5))
        .cornerRadius(18)
    }
    
    // MARK: - SEND / SIMULATED REPLY
    func sendMessage() {
        guard !messageText.isEmpty else { return }
        
        messages.append(
            ChatMessage(text: messageText,
                        isDoctor: false,
                        time: currentTime(),
                        seen: false)
        )
        messageText = ""
        
        simulateDoctorTyping()
    }
    
    func simulateDoctorTyping() {
        isTyping = true
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.3) {
            isTyping = false
            messages.append(
                ChatMessage(text: "Doctor will reply shortly…",
                            isDoctor: true,
                            time: currentTime(),
                            seen: true)
            )
        }
    }
    
    func scrollToBottom(_ proxy: ScrollViewProxy) {
        if let lastID = messages.last?.id {
            DispatchQueue.main.async {
                proxy.scrollTo(lastID, anchor: .bottom)
            }
        }
    }
    
    func currentTime() -> String {
        let f = DateFormatter()
        f.dateFormat = "h:mm a"
        return f.string(from: Date())
    }
}

// ===============================================================
// MARK: PREVIEW
// ===============================================================

//#Preview {
//    DoctorInboxView()
//}
//
