import Foundation
import SwiftData

@Model
final class Event {
    var id: UUID
    var name: String
    var lastExecutedDate: Date
    var category: EventCategory
    var notes: String
    var photoData: Data?
    var createdDate: Date
    
    init(name: String, category: EventCategory = .general, notes: String = "") {
        self.id = UUID()
        self.name = name
        self.lastExecutedDate = Date()
        self.category = category
        self.notes = notes
        self.createdDate = Date()
    }
    
    // 最後の実行から経過した時間を計算
    var timeSinceLastExecution: String {
        let formatter = DateComponentsFormatter()
        formatter.allowedUnits = [.day, .hour, .minute]
        formatter.unitsStyle = .abbreviated
        formatter.maximumUnitCount = 2
        
        return formatter.string(from: lastExecutedDate, to: Date()) ?? "不明"
    }
}

enum EventCategory: String, CaseIterable, Codable {
    case general = "一般"
    case health = "健康"
    case work = "仕事"
    case hobby = "趣味"
    case social = "社交"
    case household = "家事"
    
    var icon: String {
        switch self {
        case .general: return "circle"
        case .health: return "heart"
        case .work: return "briefcase"
        case .hobby: return "gamecontroller"
        case .social: return "person.2"
        case .household: return "house"
        }
    }
}