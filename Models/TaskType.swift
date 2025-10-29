import Foundation

enum TaskType: String, CaseIterable, Identifiable {
    case work = "Work Project"
    case homework = "Homework"
    case exercise = "Exercise"
    case cleaning = "Cleaning"
    case meeting = "Meeting"
    case email = "Email Response"
    case socialEvent = "Social Event"
    case cooking = "Cooking"
    case shopping = "Shopping"
    case phoneCall = "Phone Call"
    
    var id: String { self.rawValue }
    
    var icon: String {
        switch self {
        case .work: return "briefcase.fill"
        case .homework: return "book.fill"
        case .exercise: return "figure.run"
        case .cleaning: return "sparkles"
        case .meeting: return "person.3.fill"
        case .email: return "envelope.fill"
        case .socialEvent: return "party.popper.fill"
        case .cooking: return "fork.knife"
        case .shopping: return "cart.fill"
        case .phoneCall: return "phone.fill"
        }
    }
}
