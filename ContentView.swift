import SwiftUI

struct ContentView: View {
    @State private var selectedTab = 0
    
    var body: some View {
        TabView(selection: $selectedTab) {
            ExcuseGeneratorView()
                .tabItem {
                    Label("Excuses", systemImage: "text.bubble.fill")
                }
                .tag(0)
            
            FakeProductivityTimerView()
                .tabItem {
                    Label("Timer", systemImage: "timer.circle.fill")
                }
                .tag(1)
            
            AutoReplyView()
                .tabItem {
                    Label("Auto-Reply", systemImage: "message.fill")
                }
                .tag(2)
            
            PanicButtonView()
                .tabItem {
                    Label("Panic", systemImage: "exclamationmark.triangle.fill")
                }
                .tag(3)
        }
        .accentColor(.purple)
    }
}

#Preview {
    ContentView()
}
