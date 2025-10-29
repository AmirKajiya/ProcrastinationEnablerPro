import SwiftUI

struct FakeProductivityTimerView: View {
    @State private var isRunning = false
    @State private var elapsedTime: TimeInterval = 0
    @State private var timer: Timer?
    @State private var selectedActivity = "Deep Work Session"
    @State private var tasksCompleted = 0
    @State private var productivityScore = 0
    @State private var showStats = false
    
    let activities = [
        "Deep Work Session",
        "Strategic Planning",
        "Code Review",
        "Research & Analysis",
        "Creative Brainstorming",
        "Data Processing",
        "Quality Assurance",
        "System Optimization"
    ]
    
    var body: some View {
        NavigationView {
            ZStack {
                LinearGradient(gradient: Gradient(colors: [Color.green.opacity(0.3), Color.blue.opacity(0.3)]),
                             startPoint: .topLeading,
                             endPoint: .bottomTrailing)
                    .ignoresSafeArea()
                
                ScrollView {
                    VStack(spacing: 25) {
                        // Timer Display
                        VStack(spacing: 10) {
                            Text("Looking Busy Timer")
                                .font(.title2)
                                .fontWeight(.bold)
                            
                            ZStack {
                                Circle()
                                    .stroke(Color.white.opacity(0.3), lineWidth: 20)
                                    .frame(width: 200, height: 200)
                                
                                Circle()
                                    .trim(from: 0, to: isRunning ? 1 : 0)
                                    .stroke(
                                        LinearGradient(gradient: Gradient(colors: [Color.green, Color.blue]),
                                                     startPoint: .topLeading,
                                                     endPoint: .bottomTrailing),
                                        style: StrokeStyle(lineWidth: 20, lineCap: .round)
                                    )
                                    .frame(width: 200, height: 200)
                                    .rotationEffect(.degrees(-90))
                                    .animation(.linear(duration: 1).repeatForever(autoreverses: false), value: isRunning)
                                
                                VStack {
                                    Text(timeString(from: elapsedTime))
                                        .font(.system(size: 36, weight: .bold, design: .monospaced))
                                    Text("Productive Time")
                                        .font(.caption)
                                        .foregroundColor(.gray)
                                }
                            }
                            .padding()
                        }
                        
                        // Activity Selector
                        VStack(alignment: .leading, spacing: 10) {
                            Text("Current Activity")
                                .font(.headline)
                                .foregroundColor(.green)
                            
                            Menu {
                                ForEach(activities, id: \.self) { activity in
                                    Button(activity) {
                                        selectedActivity = activity
                                    }
                                }
                            } label: {
                                HStack {
                                    Text(selectedActivity)
                                        .foregroundColor(.primary)
                                    Spacer()
                                    Image(systemName: "chevron.down")
                                        .foregroundColor(.gray)
                                }
                                .padding()
                                .background(Color.white.opacity(0.9))
                                .cornerRadius(10)
                            }
                        }
                        .padding(.horizontal)
                        
                        // Control Buttons
                        HStack(spacing: 20) {
                            Button(action: toggleTimer) {
                                HStack {
                                    Image(systemName: isRunning ? "pause.fill" : "play.fill")
                                    Text(isRunning ? "Pause" : "Start")
                                }
                                .font(.headline)
                                .foregroundColor(.white)
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(isRunning ? Color.orange : Color.green)
                                .cornerRadius(15)
                            }
                            
                            Button(action: resetTimer) {
                                HStack {
                                    Image(systemName: "arrow.clockwise")
                                    Text("Reset")
                                }
                                .font(.headline)
                                .foregroundColor(.white)
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(Color.red)
                                .cornerRadius(15)
                            }
                        }
                        .padding(.horizontal)
                        
                        // Fake Stats
                        VStack(spacing: 15) {
                            Text("Today's Productivity")
                                .font(.headline)
                                .foregroundColor(.blue)
                            
                            HStack(spacing: 20) {
                                StatCard(title: "Tasks", value: "\(tasksCompleted)", icon: "checkmark.circle.fill", color: .green)
                                StatCard(title: "Score", value: "\(productivityScore)%", icon: "chart.line.uptrend.xyaxis", color: .blue)
                                StatCard(title: "Streak", value: "\(Int.random(in: 5...30))d", icon: "flame.fill", color: .orange)
                            }
                        }
                        .padding()
                        .background(Color.white.opacity(0.7))
                        .cornerRadius(15)
                        .padding(.horizontal)
                        
                        // Fake Activity Log
                        VStack(alignment: .leading, spacing: 10) {
                            Text("Recent Activity")
                                .font(.headline)
                                .foregroundColor(.purple)
                            
                            ForEach(0..<3) { index in
                                HStack {
                                    Image(systemName: "circle.fill")
                                        .font(.system(size: 8))
                                        .foregroundColor(.green)
                                    Text(activities.randomElement() ?? "Task")
                                        .font(.subheadline)
                                    Spacer()
                                    Text("\(Int.random(in: 15...45))m ago")
                                        .font(.caption)
                                        .foregroundColor(.gray)
                                }
                                .padding()
                                .background(Color.white.opacity(0.8))
                                .cornerRadius(10)
                            }
                        }
                        .padding(.horizontal)
                        
                        Spacer()
                    }
                    .padding(.top)
                }
            }
            .navigationTitle("Fake Productivity")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
    
    private func toggleTimer() {
        isRunning.toggle()
        
        if isRunning {
            timer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { _ in
                elapsedTime += 1
                
                // Randomly increment fake stats
                if Int.random(in: 0...30) == 0 {
                    tasksCompleted += 1
                }
                
                productivityScore = min(100, Int(elapsedTime / 60) * 2 + Int.random(in: 0...10))
            }
        } else {
            timer?.invalidate()
            timer = nil
        }
    }
    
    private func resetTimer() {
        isRunning = false
        timer?.invalidate()
        timer = nil
        elapsedTime = 0
        productivityScore = 0
    }
    
    private func timeString(from timeInterval: TimeInterval) -> String {
        let hours = Int(timeInterval) / 3600
        let minutes = (Int(timeInterval) % 3600) / 60
        let seconds = Int(timeInterval) % 60
        return String(format: "%02d:%02d:%02d", hours, minutes, seconds)
    }
}

struct StatCard: View {
    let title: String
    let value: String
    let icon: String
    let color: Color
    
    var body: some View {
        VStack(spacing: 8) {
            Image(systemName: icon)
                .font(.title2)
                .foregroundColor(color)
            Text(value)
                .font(.title3)
                .fontWeight(.bold)
            Text(title)
                .font(.caption)
                .foregroundColor(.gray)
        }
        .frame(maxWidth: .infinity)
        .padding()
        .background(Color.white.opacity(0.9))
        .cornerRadius(10)
    }
}

#Preview {
    FakeProductivityTimerView()
}
