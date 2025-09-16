import Foundation
import FirebaseFirestore
import FirebaseFirestoreSwift

struct FirestoreEvent: Identifiable, Codable, Hashable {
    @DocumentID var id: String?
    var name: String
    var lastExecutedDate: Date
    var category: EventCategory
    var notes: String
    var photoURL: String?
    var createdDate: Date
    var userId: String
    
    init(name: String, category: EventCategory = .general, notes: String = "", userId: String) {
        self.name = name
        self.lastExecutedDate = Date()
        self.category = category
        self.notes = notes
        self.createdDate = Date()
        self.userId = userId
    }
    
    // 最後の実行から経過した時間を計算
    var timeSinceLastExecution: String {
        let formatter = DateComponentsFormatter()
        formatter.allowedUnits = [.day, .hour, .minute]
        formatter.unitsStyle = .abbreviated
        formatter.maximumUnitCount = 2
        
        return formatter.string(from: lastExecutedDate, to: Date()) ?? "不明"
    }
    
    // Firestore用のデータ変換
    func toDictionary() -> [String: Any] {
        return [
            "name": name,
            "lastExecutedDate": Timestamp(date: lastExecutedDate),
            "category": category.rawValue,
            "notes": notes,
            "photoURL": photoURL ?? "",
            "createdDate": Timestamp(date: createdDate),
            "userId": userId
        ]
    }
    
    // Firestoreからのデータ変換
    static func fromDictionary(_ data: [String: Any], id: String) -> FirestoreEvent? {
        guard let name = data["name"] as? String,
              let lastExecutedTimestamp = data["lastExecutedDate"] as? Timestamp,
              let categoryRaw = data["category"] as? String,
              let category = EventCategory(rawValue: categoryRaw),
              let notes = data["notes"] as? String,
              let createdTimestamp = data["createdDate"] as? Timestamp,
              let userId = data["userId"] as? String else {
            return nil
        }
        
        var event = FirestoreEvent(name: name, category: category, notes: notes, userId: userId)
        event.id = id
        event.lastExecutedDate = lastExecutedTimestamp.dateValue()
        event.createdDate = createdTimestamp.dateValue()
        event.photoURL = data["photoURL"] as? String
        
        return event
    }
}