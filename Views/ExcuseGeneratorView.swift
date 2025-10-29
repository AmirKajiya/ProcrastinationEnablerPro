import SwiftUI

struct ExcuseGeneratorView: View {
    @State private var selectedTaskType: TaskType = .work
    @State private var currentExcuse: Excuse?
    @State private var showingExcuse = false
    @State private var copiedToClipboard = false
    
    var body: some View {
        NavigationView {
            ZStack {
                LinearGradient(gradient: Gradient(colors: [Color.purple.opacity(0.3), Color.blue.opacity(0.3)]),
                             startPoint: .topLeading,
                             endPoint: .bottomTrailing)
                    .ignoresSafeArea()
                
                VStack(spacing: 20) {
                    Text("Select Your Task Type")
                        .font(.title2)
                        .fontWeight(.bold)
                        .padding(.top)
                    
                    ScrollView {
                        LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 15) {
                            ForEach(TaskType.allCases) { taskType in
                                TaskTypeButton(taskType: taskType, isSelected: selectedTaskType == taskType) {
                                    selectedTaskType = taskType
                                    withAnimation {
                                        showingExcuse = false
                                    }
                                }
                            }
                        }
                        .padding(.horizontal)
                    }
                    
                    Button(action: generateExcuse) {
                        HStack {
                            Image(systemName: "wand.and.stars")
                                .font(.title2)
                            Text("Generate Excuse")
                                .font(.headline)
                        }
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(
                            LinearGradient(gradient: Gradient(colors: [Color.purple, Color.blue]),
                                         startPoint: .leading,
                                         endPoint: .trailing)
                        )
                        .cornerRadius(15)
                        .shadow(radius: 5)
                    }
                    .padding(.horizontal)
                    
                    if showingExcuse, let excuse = currentExcuse {
                        VStack(alignment: .leading, spacing: 15) {
                            Text("Your Scientific Excuse:")
                                .font(.headline)
                                .foregroundColor(.purple)
                            
                            Text(excuse.text)
                                .font(.body)
                                .padding()
                                .background(Color.white.opacity(0.9))
                                .cornerRadius(10)
                            
                            Text("Scientific Basis:")
                                .font(.subheadline)
                                .fontWeight(.semibold)
                                .foregroundColor(.blue)
                            
                            Text(excuse.scientificBasis)
                                .font(.caption)
                                .italic()
                                .padding(.horizontal)
                            
                            HStack(spacing: 15) {
                                Button(action: copyToClipboard) {
                                    HStack {
                                        Image(systemName: copiedToClipboard ? "checkmark.circle.fill" : "doc.on.doc")
                                        Text(copiedToClipboard ? "Copied!" : "Copy")
                                    }
                                    .foregroundColor(.white)
                                    .padding()
                                    .background(copiedToClipboard ? Color.green : Color.purple)
                                    .cornerRadius(10)
                                }
                                
                                ShareLink(item: excuse.text) {
                                    HStack {
                                        Image(systemName: "square.and.arrow.up")
                                        Text("Share")
                                    }
                                    .foregroundColor(.white)
                                    .padding()
                                    .background(Color.blue)
                                    .cornerRadius(10)
                                }
                            }
                        }
                        .padding()
                        .background(Color.white.opacity(0.7))
                        .cornerRadius(15)
                        .shadow(radius: 10)
                        .padding(.horizontal)
                        .transition(.scale.combined(with: .opacity))
                    }
                    
                    Spacer()
                }
            }
            .navigationTitle("Excuse Generator")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
    
    private func generateExcuse() {
        copiedToClipboard = false
        let excuse = ExcuseGenerator.shared.generateExcuse(for: selectedTaskType)
        withAnimation(.spring()) {
            currentExcuse = excuse
            showingExcuse = true
        }
    }
    
    private func copyToClipboard() {
        if let excuse = currentExcuse {
            UIPasteboard.general.string = excuse.text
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
}

struct TaskTypeButton: View {
    let taskType: TaskType
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            VStack(spacing: 8) {
                Image(systemName: taskType.icon)
                    .font(.system(size: 30))
                Text(taskType.rawValue)
                    .font(.caption)
                    .fontWeight(.medium)
                    .multilineTextAlignment(.center)
            }
            .foregroundColor(isSelected ? .white : .purple)
            .frame(maxWidth: .infinity)
            .padding()
            .background(isSelected ? Color.purple : Color.white.opacity(0.8))
            .cornerRadius(15)
            .shadow(radius: isSelected ? 8 : 3)
            .scaleEffect(isSelected ? 1.05 : 1.0)
        }
    }
}

#Preview {
    ExcuseGeneratorView()
}
