import SwiftUI

struct PanicButtonView: View {
    @State private var currentEmergency: EmergencyScenario?
    @State private var isActivated = false
    @State private var pulseAnimation = false
    @State private var copiedToClipboard = false
    @State private var selectedSeverity: EmergencySeverity?
    @State private var showEmergencyList = false
    
    var body: some View {
        NavigationView {
            ZStack {
                // Background gradient based on activation state
                LinearGradient(
                    gradient: Gradient(colors: isActivated ?
                        [Color.red.opacity(0.6), Color.orange.opacity(0.6)] :
                        [Color.red.opacity(0.2), Color.pink.opacity(0.2)]),
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .ignoresSafeArea()
                .animation(.easeInOut(duration: 0.5), value: isActivated)
                
                ScrollView {
                    VStack(spacing: 25) {
                        // Warning Header
                        VStack(spacing: 10) {
                            Image(systemName: "exclamationmark.triangle.fill")
                                .font(.system(size: 50))
                                .foregroundColor(isActivated ? .red : .orange)
                                .scaleEffect(pulseAnimation ? 1.2 : 1.0)
                                .animation(.easeInOut(duration: 0.8).repeatForever(autoreverses: true), value: pulseAnimation)
                            
                            Text("Emergency Excuse Generator")
                                .font(.title2)
                                .fontWeight(.bold)
                                .multilineTextAlignment(.center)
                            
                            Text("For when you need an excuse RIGHT NOW")
                                .font(.subheadline)
                                .foregroundColor(.gray)
                                .multilineTextAlignment(.center)
                        }
                        .padding()
                        
                        // Main Panic Button
                        Button(action: activatePanicButton) {
                            ZStack {
                                Circle()
                                    .fill(
                                        LinearGradient(
                                            gradient: Gradient(colors: [Color.red, Color.red.opacity(0.7)]),
                                            startPoint: .topLeading,
                                            endPoint: .bottomTrailing
                                        )
                                    )
                                    .frame(width: 200, height: 200)
                                    .shadow(color: .red.opacity(0.5), radius: isActivated ? 30 : 10)
                                    .scaleEffect(isActivated ? 1.1 : 1.0)
                                
                                VStack(spacing: 10) {
                                    Image(systemName: "exclamationmark.triangle.fill")
                                        .font(.system(size: 50))
                                        .foregroundColor(.white)
                                    Text("PANIC")
                                        .font(.title)
                                        .fontWeight(.bold)
                                        .foregroundColor(.white)
                                    Text("TAP NOW")
                                        .font(.caption)
                                        .foregroundColor(.white.opacity(0.9))
                                }
                            }
                        }
                        .padding()
                        
                        // Severity Selector
                        VStack(alignment: .leading, spacing: 10) {
                            Text("Select Emergency Level")
                                .font(.headline)
                                .foregroundColor(.red)
                                .padding(.horizontal)
                            
                            ScrollView(.horizontal, showsIndicators: false) {
                                HStack(spacing: 10) {
                                    SeverityButton(severity: nil, isSelected: selectedSeverity == nil, title: "Random") {
                                        selectedSeverity = nil
                                    }
                                    
                                    ForEach(EmergencySeverity.allCases, id: \.self) { severity in
                                        SeverityButton(severity: severity, isSelected: selectedSeverity == severity, title: severity.rawValue) {
                                            selectedSeverity = severity
                                        }
                                    }
                                }
                                .padding(.horizontal)
                            }
                        }
                        
                        // Emergency Display
                        if isActivated, let emergency = currentEmergency {
                            VStack(spacing: 20) {
                                // Emergency Card
                                VStack(alignment: .leading, spacing: 15) {
                                    HStack {
                                        Image(systemName: emergency.icon)
                                            .font(.system(size: 40))
                                            .foregroundColor(severityColor(emergency.severity))
                                        
                                        VStack(alignment: .leading, spacing: 5) {
                                            Text(emergency.title)
                                                .font(.title3)
                                                .fontWeight(.bold)
                                            
                                            Text(emergency.severity.rawValue.uppercased())
                                                .font(.caption)
                                                .fontWeight(.bold)
                                                .foregroundColor(.white)
                                                .padding(.horizontal, 10)
                                                .padding(.vertical, 4)
                                                .background(severityColor(emergency.severity))
                                                .cornerRadius(8)
                                        }
                                        
                                        Spacer()
                                    }
                                    
                                    Text(emergency.description)
                                        .font(.subheadline)
                                        .foregroundColor(.gray)
                                    
                                    Divider()
                                    
                                    Text("Your Excuse:")
                                        .font(.headline)
                                        .foregroundColor(.red)
                                    
                                    Text(emergency.excuseText)
                                        .font(.body)
                                        .padding()
                                        .background(Color.white.opacity(0.5))
                                        .cornerRadius(10)
                                    
                                    // Action Buttons
                                    HStack(spacing: 15) {
                                        Button(action: copyEmergency) {
                                            HStack {
                                                Image(systemName: copiedToClipboard ? "checkmark.circle.fill" : "doc.on.doc.fill")
                                                Text(copiedToClipboard ? "Copied!" : "Copy")
                                            }
                                            .font(.headline)
                                            .foregroundColor(.white)
                                            .frame(maxWidth: .infinity)
                                            .padding()
                                            .background(copiedToClipboard ? Color.green : Color.red)
                                            .cornerRadius(10)
                                        }
                                        
                                        ShareLink(item: emergency.excuseText) {
                                            HStack {
                                                Image(systemName: "square.and.arrow.up")
                                                Text("Share")
                                            }
                                            .font(.headline)
                                            .foregroundColor(.white)
                                            .frame(maxWidth: .infinity)
                                            .padding()
                                            .background(Color.orange)
                                            .cornerRadius(10)
                                        }
                                    }
                                }
                                .padding()
                                .background(Color.white.opacity(0.9))
                                .cornerRadius(15)
                                .shadow(radius: 10)
                                
                                // Reset Button
                                Button(action: resetPanic) {
                                    HStack {
                                        Image(systemName: "arrow.clockwise")
                                        Text("Generate New Emergency")
                                    }
                                    .font(.headline)
                                    .foregroundColor(.white)
                                    .frame(maxWidth: .infinity)
                                    .padding()
                                    .background(Color.purple)
                                    .cornerRadius(10)
                                }
                            }
                            .padding(.horizontal)
                            .transition(.scale.combined(with: .opacity))
                        }
                        
                        // Browse All Emergencies Button
                        Button(action: { showEmergencyList.toggle() }) {
                            HStack {
                                Image(systemName: "list.bullet")
                                Text("Browse All Emergencies")
                            }
                            .font(.headline)
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.blue)
                            .cornerRadius(10)
                        }
                        .padding(.horizontal)
                        
                        Spacer()
                    }
                    .padding(.top)
                }
            }
            .navigationTitle("Panic Button")
            .navigationBarTitleDisplayMode(.inline)
            .sheet(isPresented: $showEmergencyList) {
                EmergencyListView()
            }
        }
        .onAppear {
            pulseAnimation = true
        }
    }
    
    private func activatePanicButton() {
        copiedToClipboard = false
        
        if let severity = selectedSeverity {
            let emergencies = EmergencyManager.shared.getEmergencies(bySeverity: severity)
            currentEmergency = emergencies.randomElement()
        } else {
            currentEmergency = EmergencyManager.shared.getRandomEmergency()
        }
        
        withAnimation(.spring()) {
            isActivated = true
        }
        
        // Haptic feedback
        let generator = UINotificationFeedbackGenerator()
        generator.notificationOccurred(.warning)
    }
    
    private func resetPanic() {
        activatePanicButton()
    }
    
    private func copyEmergency() {
        if let emergency = currentEmergency {
            UIPasteboard.general.string = emergency.excuseText
            withAnimation {
                copiedToClipboard = true
            }
            
            DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
                withAnimation {
                    copiedToClipboard = false
                }
            }
        }
    }
    
    private func severityColor(_ severity: EmergencySeverity) -> Color {
        switch severity {
        case .mild: return .yellow
        case .moderate: return .orange
        case .severe: return .red
        case .critical: return .purple
        }
    }
}

struct SeverityButton: View {
    let severity: EmergencySeverity?
    let isSelected: Bool
    let title: String
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.subheadline)
                .fontWeight(.semibold)
                .foregroundColor(isSelected ? .white : .primary)
                .padding(.horizontal, 16)
                .padding(.vertical, 10)
                .background(isSelected ? buttonColor : Color.white.opacity(0.8))
                .cornerRadius(20)
                .overlay(
                    RoundedRectangle(cornerRadius: 20)
                        .stroke(buttonColor, lineWidth: isSelected ? 0 : 2)
                )
        }
    }
    
    var buttonColor: Color {
        guard let severity = severity else { return .gray }
        switch severity {
        case .mild: return .yellow
        case .moderate: return .orange
        case .severe: return .red
        case .critical: return .purple
        }
    }
}

struct EmergencyListView: View {
    @Environment(\.dismiss) var dismiss
    @State private var selectedSeverityFilter: EmergencySeverity?
    
    var filteredEmergencies: [EmergencyScenario] {
        if let severity = selectedSeverityFilter {
            return EmergencyManager.shared.getEmergencies(bySeverity: severity)
        }
        return EmergencyManager.shared.getAllEmergencies()
    }
    
    var body: some View {
        NavigationView {
            ZStack {
                Color.gray.opacity(0.1).ignoresSafeArea()
                
                VStack(spacing: 0) {
                    // Filter
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 10) {
                            FilterChip(title: "All", isSelected: selectedSeverityFilter == nil) {
                                selectedSeverityFilter = nil
                            }
                            
                            ForEach(EmergencySeverity.allCases, id: \.self) { severity in
                                FilterChip(title: severity.rawValue, isSelected: selectedSeverityFilter == severity) {
                                    selectedSeverityFilter = severity
                                }
                            }
                        }
                        .padding()
                    }
                    
                    ScrollView {
                        LazyVStack(spacing: 15) {
                            ForEach(filteredEmergencies) { emergency in
                                EmergencyListCard(emergency: emergency)
                            }
                        }
                        .padding()
                    }
                }
            }
            .navigationTitle("All Emergencies")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Done") {
                        dismiss()
                    }
                }
            }
        }
    }
}

struct FilterChip: View {
    let title: String
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.subheadline)
                .fontWeight(.medium)
                .foregroundColor(isSelected ? .white : .primary)
                .padding(.horizontal, 16)
                .padding(.vertical, 8)
                .background(isSelected ? Color.red : Color.white)
                .cornerRadius(20)
                .shadow(radius: 2)
        }
    }
}

struct EmergencyListCard: View {
    let emergency: EmergencyScenario
    @State private var isCopied = false
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Image(systemName: emergency.icon)
                    .font(.title2)
                    .foregroundColor(severityColor)
                
                VStack(alignment: .leading, spacing: 4) {
                    Text(emergency.title)
                        .font(.headline)
                    Text(emergency.severity.rawValue)
                        .font(.caption)
                        .foregroundColor(.white)
                        .padding(.horizontal, 8)
                        .padding(.vertical, 3)
                        .background(severityColor)
                        .cornerRadius(6)
                }
                
                Spacer()
            }
            
            Text(emergency.description)
                .font(.subheadline)
                .foregroundColor(.gray)
            
            Text(emergency.excuseText)
                .font(.body)
                .padding()
                .background(Color.gray.opacity(0.1))
                .cornerRadius(8)
            
            Button(action: copyText) {
                HStack {
                    Image(systemName: isCopied ? "checkmark.circle.fill" : "doc.on.doc")
                    Text(isCopied ? "Copied!" : "Copy Excuse")
                }
                .font(.subheadline)
                .foregroundColor(.white)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 10)
                .background(isCopied ? Color.green : Color.red)
                .cornerRadius(8)
            }
        }
        .padding()
        .background(Color.white)
        .cornerRadius(15)
        .shadow(radius: 3)
    }
    
    private var severityColor: Color {
        switch emergency.severity {
        case .mild: return .yellow
        case .moderate: return .orange
        case .severe: return .red
        case .critical: return .purple
        }
    }
    
    private func copyText() {
        UIPasteboard.general.string = emergency.excuseText
        withAnimation {
            isCopied = true
        }
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
            withAnimation {
                isCopied = false
            }
        }
    }
}

#Preview {
    PanicButtonView()
}
