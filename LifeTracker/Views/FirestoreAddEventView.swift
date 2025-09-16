import SwiftUI

struct FirestoreAddEventView: View {
    @EnvironmentObject var authService: AuthenticationService
    @EnvironmentObject var firestoreService: FirestoreService
    @Environment(\.dismiss) private var dismiss
    
    @State private var eventName = ""
    @State private var selectedCategory = EventCategory.general
    @State private var notes = ""
    @State private var selectedDate = Date()
    @State private var isSaving = false
    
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
                    .disabled(isSaving)
                }
                
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button {
                        Task {
                            await saveEvent()
                        }
                    } label: {
                        if isSaving {
                            ProgressView()
                                .progressViewStyle(CircularProgressViewStyle())
                                .scaleEffect(0.8)
                        } else {
                            Text("保存")
                        }
                    }
                    .disabled(eventName.isEmpty || isSaving)
                }
            }
        }
    }
    
    private func saveEvent() async {
        guard let userId = authService.user?.uid else { return }
        
        isSaving = true
        
        var newEvent = FirestoreEvent(name: eventName, category: selectedCategory, notes: notes, userId: userId)
        newEvent.lastExecutedDate = selectedDate
        
        await firestoreService.createEvent(newEvent)
        
        isSaving = false
        
        // エラーがない場合のみ画面を閉じる
        if firestoreService.errorMessage.isEmpty {
            dismiss()
        }
    }
}

#Preview {
    FirestoreAddEventView()
        .environmentObject(AuthenticationService())
        .environmentObject(FirestoreService())
}