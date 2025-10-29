import SwiftUI

struct AutoReplyView: View {
    @State private var selectedCategory = "All"
    @State private var searchText = ""
    @State private var copiedTemplateId: UUID?
    
    let categories = AutoReplyManager.shared.getCategories()
    
    var filteredTemplates: [AutoReplyTemplate] {
        let categoryFiltered = AutoReplyManager.shared.getTemplates(for: selectedCategory)
        
        if searchText.isEmpty {
            return categoryFiltered
        }
        
        return categoryFiltered.filter { template in
            template.title.localizedCaseInsensitiveContains(searchText) ||
            template.message.localizedCaseInsensitiveContains(searchText)
        }
    }
    
    var body: some View {
        NavigationView {
            ZStack {
                LinearGradient(gradient: Gradient(colors: [Color.orange.opacity(0.3), Color.pink.opacity(0.3)]),
                             startPoint: .topLeading,
                             endPoint: .bottomTrailing)
                    .ignoresSafeArea()
                
                VStack(spacing: 0) {
                    // Search Bar
                    HStack {
                        Image(systemName: "magnifyingglass")
                            .foregroundColor(.gray)
                        TextField("Search templates...", text: $searchText)
                    }
                    .padding()
                    .background(Color.white.opacity(0.9))
                    .cornerRadius(10)
                    .padding()
                    
                    // Category Filter
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 10) {
                            ForEach(categories, id: \.self) { category in
                                CategoryChip(
                                    title: category,
                                    isSelected: selectedCategory == category
                                ) {
                                    withAnimation {
                                        selectedCategory = category
                                    }
                                }
                            }
                        }
                        .padding(.horizontal)
                    }
                    .padding(.bottom)
                    
                    // Templates List
                    ScrollView {
                        LazyVStack(spacing: 15) {
                            ForEach(filteredTemplates) { template in
                                TemplateCard(
                                    template: template,
                                    isCopied: copiedTemplateId == template.id
                                ) {
                                    copyTemplate(template)
                                }
                            }
                        }
                        .padding()
                    }
                }
            }
            .navigationTitle("Auto-Reply Templates")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
    
    private func copyTemplate(_ template: AutoReplyTemplate) {
        UIPasteboard.general.string = template.message
        withAnimation {
            copiedTemplateId = template.id
        }
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
            withAnimation {
                if copiedTemplateId == template.id {
                    copiedTemplateId = nil
                }
            }
        }
    }
}

struct CategoryChip: View {
    let title: String
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.subheadline)
                .fontWeight(.medium)
                .foregroundColor(isSelected ? .white : .orange)
                .padding(.horizontal, 16)
                .padding(.vertical, 8)
                .background(isSelected ? Color.orange : Color.white.opacity(0.8))
                .cornerRadius(20)
        }
    }
}

struct TemplateCard: View {
    let template: AutoReplyTemplate
    let isCopied: Bool
    let onCopy: () -> Void
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Image(systemName: template.icon)
                    .font(.title2)
                    .foregroundColor(.orange)
                
                VStack(alignment: .leading, spacing: 4) {
                    Text(template.title)
                        .font(.headline)
                    Text(template.category)
                        .font(.caption)
                        .foregroundColor(.gray)
                }
                
                Spacer()
            }
            
            Text(template.message)
                .font(.body)
                .foregroundColor(.primary)
                .lineLimit(nil)
                .fixedSize(horizontal: false, vertical: true)
            
            HStack {
                Button(action: onCopy) {
                    HStack {
                        Image(systemName: isCopied ? "checkmark.circle.fill" : "doc.on.doc.fill")
                        Text(isCopied ? "Copied!" : "Copy Template")
                    }
                    .font(.subheadline)
                    .foregroundColor(.white)
                    .padding(.horizontal, 16)
                    .padding(.vertical, 8)
                    .background(isCopied ? Color.green : Color.orange)
                    .cornerRadius(10)
                }
                
                Spacer()
                
                ShareLink(item: template.message) {
                    HStack {
                        Image(systemName: "square.and.arrow.up")
                        Text("Share")
                    }
                    .font(.subheadline)
                    .foregroundColor(.white)
                    .padding(.horizontal, 16)
                    .padding(.vertical, 8)
                    .background(Color.pink)
                    .cornerRadius(10)
                }
            }
        }
        .padding()
        .background(Color.white.opacity(0.9))
        .cornerRadius(15)
        .shadow(radius: 5)
    }
}

#Preview {
    AutoReplyView()
}
