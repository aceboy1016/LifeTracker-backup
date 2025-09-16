import Foundation
import FirebaseFirestore
import FirebaseFirestoreSwift
import Combine

@MainActor
class FirestoreService: ObservableObject {
    @Published var events: [FirestoreEvent] = []
    @Published var isLoading = false
    @Published var errorMessage = ""
    
    private let db = Firestore.firestore()
    private var eventsListener: ListenerRegistration?
    private var currentUserId: String?
    
    init() {
        // Firestore設定の最適化
        let settings = FirestoreSettings()
        settings.isPersistenceEnabled = true
        db.settings = settings
    }
    
    deinit {
        eventsListener?.remove()
    }
    
    // リアルタイムリスナーのセットアップ
    func setupEventListener(for userId: String) {
        guard currentUserId != userId else { return }
        
        // 既存のリスナーを削除
        eventsListener?.remove()
        currentUserId = userId
        
        isLoading = true
        
        eventsListener = db.collection("users")
            .document(userId)
            .collection("events")
            .order(by: "lastExecutedDate", descending: true)
            .addSnapshotListener { [weak self] snapshot, error in
                Task { @MainActor in
                    self?.isLoading = false
                    
                    if let error = error {
                        self?.errorMessage = "データの取得に失敗しました: \(error.localizedDescription)"
                        return
                    }
                    
                    guard let documents = snapshot?.documents else { return }
                    
                    self?.events = documents.compactMap { document in
                        try? document.data(as: FirestoreEvent.self)
                    }
                }
            }
    }
    
    // リスナーの停止
    func stopListening() {
        eventsListener?.remove()
        eventsListener = nil
        currentUserId = nil
        events = []
    }
    
    // イベントの作成
    func createEvent(_ event: FirestoreEvent) async {
        guard let userId = event.userId.isEmpty ? nil : event.userId else {
            errorMessage = "ユーザーIDが必要です"
            return
        }
        
        do {
            _ = try await db.collection("users")
                .document(userId)
                .collection("events")
                .addDocument(from: event)
        } catch {
            errorMessage = "イベントの作成に失敗しました: \(error.localizedDescription)"
        }
    }
    
    // イベントの更新
    func updateEvent(_ event: FirestoreEvent) async {
        guard let eventId = event.id,
              !event.userId.isEmpty else {
            errorMessage = "イベントIDまたはユーザーIDが不正です"
            return
        }
        
        do {
            try await db.collection("users")
                .document(event.userId)
                .collection("events")
                .document(eventId)
                .setData(from: event)
        } catch {
            errorMessage = "イベントの更新に失敗しました: \(error.localizedDescription)"
        }
    }
    
    // イベントの削除
    func deleteEvent(_ event: FirestoreEvent) async {
        guard let eventId = event.id,
              !event.userId.isEmpty else {
            errorMessage = "イベントIDまたはユーザーIDが不正です"
            return
        }
        
        do {
            try await db.collection("users")
                .document(event.userId)
                .collection("events")
                .document(eventId)
                .delete()
        } catch {
            errorMessage = "イベントの削除に失敗しました: \(error.localizedDescription)"
        }
    }
    
    // 最終実行日の更新
    func markEventAsExecuted(_ event: FirestoreEvent) async {
        var updatedEvent = event
        updatedEvent.lastExecutedDate = Date()
        await updateEvent(updatedEvent)
    }
    
    // ユーザーのすべてのイベントを取得（一回限り）
    func fetchEvents(for userId: String) async {
        isLoading = true
        errorMessage = ""
        
        do {
            let snapshot = try await db.collection("users")
                .document(userId)
                .collection("events")
                .order(by: "lastExecutedDate", descending: true)
                .getDocuments()
            
            self.events = snapshot.documents.compactMap { document in
                try? document.data(as: FirestoreEvent.self)
            }
        } catch {
            self.errorMessage = "データの取得に失敗しました: \(error.localizedDescription)"
        }
        
        isLoading = false
    }
    
    // エラーメッセージのクリア
    func clearError() {
        errorMessage = ""
    }
}