import SwiftUI

struct FirestoreEventRowView: View {
    let event: FirestoreEvent
    
    var body: some View {
        HStack {
            // カテゴリアイコン
            Image(systemName: event.category.icon)
                .foregroundColor(.blue)
                .frame(width: 24, height: 24)
            
            VStack(alignment: .leading, spacing: 4) {
                Text(event.name)
                    .font(.headline)
                
                Text("最終実行: \(event.timeSinceLastExecution)前")
                    .font(.caption)
                    .foregroundColor(.secondary)
                
                if !event.notes.isEmpty {
                    Text(event.notes)
                        .font(.caption2)
                        .foregroundColor(.secondary)
                        .lineLimit(1)
                }
            }
            
            Spacer()
            
            VStack {
                Text(formatDate(event.lastExecutedDate))
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
        }
        .padding(.vertical, 2)
    }
    
    private func formatDate(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateStyle = .short
        formatter.timeStyle = .short
        return formatter.string(from: date)
    }
}

#Preview {
    let sampleEvent = FirestoreEvent(name: "運動", category: .health, notes: "ジムで30分", userId: "sample-user-id")
    return FirestoreEventRowView(event: sampleEvent)
}