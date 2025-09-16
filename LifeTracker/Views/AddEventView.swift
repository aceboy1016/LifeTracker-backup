import SwiftUI
import SwiftData

struct AddEventView: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss
    
    @State private var eventName = ""
    @State private var selectedCategory = EventCategory.general
    @State private var notes = ""
    @State private var selectedDate = Date()
    
    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("基本情報")) {
                    TextField("イベント名", text: $eventName)
                    
                    Picker("カテゴリ", selection: $selectedCategory) {
                        ForEach(EventCategory.allCases, id: \.self) { category in
                            HStack {
                                Image(systemName: category.icon)
                                Text(category.rawValue)
                            }
                            .tag(category)
                        }
                    }
                }
                
                Section(header: Text("詳細")) {
                    DatePicker("実行日時", selection: $selectedDate, displayedComponents: [.date, .hourAndMinute])
                    
                    TextField("メモ（任意）", text: $notes, axis: .vertical)
                        .lineLimit(3...6)
                }
            }
            .navigationTitle("新しいイベント")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("キャンセル") {
                        dismiss()
                    }
                }
                
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("保存") {
                        saveEvent()
                    }
                    .disabled(eventName.isEmpty)
                }
            }
        }
    }
    
    private func saveEvent() {
        let newEvent = Event(name: eventName, category: selectedCategory, notes: notes)
        newEvent.lastExecutedDate = selectedDate
        
        modelContext.insert(newEvent)
        try? modelContext.save()
        
        dismiss()
    }
}

#Preview {
    AddEventView()
        .modelContainer(for: Event.self, inMemory: true)
}