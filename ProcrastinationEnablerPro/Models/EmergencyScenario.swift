import Foundation

struct EmergencyScenario: Identifiable {
    let id = UUID()
    let title: String
    let description: String
    let severity: EmergencySeverity
    let icon: String
    let excuseText: String
}

enum EmergencySeverity: String, CaseIterable {
    case mild = "Mild"
    case moderate = "Moderate"
    case severe = "Severe"
    case critical = "Critical"
    
    var color: String {
        switch self {
        case .mild: return "yellow"
        case .moderate: return "orange"
        case .severe: return "red"
        case .critical: return "purple"
        }
    }
}

class EmergencyManager {
    static let shared = EmergencyManager()
    
    let emergencies: [EmergencyScenario] = [
        // Mild Emergencies
        EmergencyScenario(
            title: "Coffee Machine Malfunction",
            description: "Critical caffeine delivery system failure detected",
            severity: .mild,
            icon: "cup.and.saucer.fill",
            excuseText: "Emergency! The coffee machine is broken and I can't function without caffeine. Need to resolve this crisis immediately. ☕"
        ),
        EmergencyScenario(
            title: "Internet Connectivity Issues",
            description: "Experiencing intermittent connection problems",
            severity: .mild,
            icon: "wifi.exclamationmark",
            excuseText: "My internet connection is extremely unstable right now. Can't risk losing work. Will reconnect when it's stable. 📡"
        ),
        EmergencyScenario(
            title: "Urgent Pet Situation",
            description: "Pet requires immediate attention",
            severity: .mild,
            icon: "pawprint.fill",
            excuseText: "My pet is acting strange and needs immediate attention. Can't focus on anything else right now. Will update soon! 🐾"
        ),
        EmergencyScenario(
            title: "Package Delivery",
            description: "Time-sensitive delivery requiring signature",
            severity: .mild,
            icon: "shippingbox.fill",
            excuseText: "I have a critical package delivery that requires my signature. Can't miss it. Will be back shortly! 📦"
        ),
        
        // Moderate Emergencies
        EmergencyScenario(
            title: "Computer System Crash",
            description: "Major system failure requiring immediate recovery",
            severity: .moderate,
            icon: "exclamationmark.triangle.fill",
            excuseText: "EMERGENCY: My computer just crashed and I'm in recovery mode. All my work might be lost. Dealing with this crisis now! 💻"
        ),
        EmergencyScenario(
            title: "Family Emergency Call",
            description: "Urgent family matter requiring attention",
            severity: .moderate,
            icon: "phone.fill.badge.exclamationmark",
            excuseText: "Family emergency - need to handle this immediately. Will be unavailable for the next few hours. Thanks for understanding. 👨‍👩‍👧"
        ),
        EmergencyScenario(
            title: "Home Maintenance Crisis",
            description: "Urgent home repair situation",
            severity: .moderate,
            icon: "house.fill",
            excuseText: "Emergency home situation - water leak/electrical issue that needs immediate attention. Can't ignore this! 🏠"
        ),
        EmergencyScenario(
            title: "Health Appointment",
            description: "Unexpected medical appointment",
            severity: .moderate,
            icon: "cross.case.fill",
            excuseText: "Had to schedule an urgent health appointment. These things can't wait. Will be back as soon as possible. 🏥"
        ),
        EmergencyScenario(
            title: "Car Breakdown",
            description: "Vehicle malfunction requiring immediate attention",
            severity: .moderate,
            icon: "car.fill",
            excuseText: "My car broke down and I'm dealing with roadside assistance. This is taking longer than expected. 🚗"
        ),
        
        // Severe Emergencies
        EmergencyScenario(
            title: "Data Loss Crisis",
            description: "Critical data corruption detected",
            severity: .severe,
            icon: "externaldrive.fill.badge.exclamationmark",
            excuseText: "CRITICAL: Experiencing major data loss. All my files are corrupted. In emergency recovery mode. This is a disaster! 💾"
        ),
        EmergencyScenario(
            title: "Security Breach Alert",
            description: "Potential security compromise detected",
            severity: .severe,
            icon: "lock.shield.fill",
            excuseText: "URGENT: Detected suspicious activity on my accounts. Dealing with potential security breach. All systems locked down! 🔒"
        ),
        EmergencyScenario(
            title: "Power Outage",
            description: "Complete power failure in area",
            severity: .severe,
            icon: "bolt.slash.fill",
            excuseText: "Major power outage in my area. No electricity, no internet. Can't do anything until power is restored. ⚡"
        ),
        EmergencyScenario(
            title: "Weather Emergency",
            description: "Severe weather conditions",
            severity: .severe,
            icon: "cloud.bolt.rain.fill",
            excuseText: "Severe weather alert in my area. Need to secure everything and stay safe. Will be offline until this passes. 🌩️"
        ),
        
        // Critical Emergencies
        EmergencyScenario(
            title: "System-Wide Failure",
            description: "Complete technology infrastructure collapse",
            severity: .critical,
            icon: "exclamationmark.octagon.fill",
            excuseText: "CRITICAL EMERGENCY: Complete system failure. Everything is down. This is unprecedented. Will need significant time to recover. 🚨"
        ),
        EmergencyScenario(
            title: "Identity Theft Alert",
            description: "Confirmed identity theft requiring immediate action",
            severity: .critical,
            icon: "person.fill.xmark",
            excuseText: "CRITICAL: Identity theft detected. Must freeze all accounts and file reports immediately. This takes priority over everything! 🆘"
        ),
        EmergencyScenario(
            title: "Legal Emergency",
            description: "Urgent legal matter requiring immediate attention",
            severity: .critical,
            icon: "building.columns.fill",
            excuseText: "Legal emergency requiring immediate attention. Cannot discuss details. Will be unavailable indefinitely. ⚖️"
        ),
        EmergencyScenario(
            title: "Natural Disaster",
            description: "Natural disaster in immediate vicinity",
            severity: .critical,
            icon: "flame.fill",
            excuseText: "EMERGENCY: Natural disaster situation. Need to evacuate/secure location immediately. Safety is priority. 🆘"
        ),
        EmergencyScenario(
            title: "Medical Emergency",
            description: "Serious medical situation",
            severity: .critical,
            icon: "heart.text.square.fill",
            excuseText: "Medical emergency. Heading to hospital/dealing with urgent health crisis. Will update when possible. 🚑"
        ),
        
        // Tech-Specific Emergencies
        EmergencyScenario(
            title: "Cloud Service Outage",
            description: "Major cloud service provider experiencing issues",
            severity: .moderate,
            icon: "icloud.slash.fill",
            excuseText: "All my cloud services are down. Can't access any of my files or tools. Waiting for service restoration. ☁️"
        ),
        EmergencyScenario(
            title: "Backup Failure",
            description: "Critical backup system malfunction",
            severity: .severe,
            icon: "externaldrive.badge.exclamationmark",
            excuseText: "My backup system failed and I need to fix it before doing anything else. Can't risk losing more data! 💿"
        ),
        EmergencyScenario(
            title: "Software License Expiration",
            description: "Critical software licenses expired",
            severity: .moderate,
            icon: "key.fill",
            excuseText: "All my software licenses just expired. Can't access essential tools. Dealing with licensing department now. 🔑"
        ),
        
        // Work-From-Home Specific
        EmergencyScenario(
            title: "Neighbor Construction",
            description: "Unexpected loud construction noise",
            severity: .mild,
            icon: "hammer.fill",
            excuseText: "Emergency construction started next door. It's impossibly loud. Need to relocate to work. Give me some time! 🔨"
        ),
        EmergencyScenario(
            title: "Childcare Emergency",
            description: "Unexpected childcare situation",
            severity: .moderate,
            icon: "figure.and.child.holdinghands",
            excuseText: "Childcare emergency - school/daycare closed unexpectedly. Need to handle this immediately. 👶"
        ),
        EmergencyScenario(
            title: "Home Office Disaster",
            description: "Major home office equipment failure",
            severity: .moderate,
            icon: "desktopcomputer",
            excuseText: "My entire home office setup just failed. Monitor, keyboard, everything. Need to troubleshoot or replace equipment. 🖥️"
        )
    ]
    
    func getRandomEmergency() -> EmergencyScenario {
        return emergencies.randomElement() ?? emergencies[0]
    }
    
    func getEmergencies(bySeverity severity: EmergencySeverity) -> [EmergencyScenario] {
        return emergencies.filter { $0.severity == severity }
    }
    
    func getAllEmergencies() -> [EmergencyScenario] {
        return emergencies
    }
}
