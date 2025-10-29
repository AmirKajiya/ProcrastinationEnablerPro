import Foundation

struct AutoReplyTemplate: Identifiable {
    let id = UUID()
    let category: String
    let title: String
    let message: String
    let icon: String
}

class AutoReplyManager {
    static let shared = AutoReplyManager()
    
    let templates: [AutoReplyTemplate] = [
        // Professional Delays
        AutoReplyTemplate(
            category: "Professional",
            title: "Strategic Review",
            message: "Thanks for checking in! I'm currently conducting a comprehensive strategic review of this project to ensure optimal outcomes. I'll have a detailed update for you by [INSERT DATE]. Quality over speed! 🎯",
            icon: "briefcase.fill"
        ),
        AutoReplyTemplate(
            category: "Professional",
            title: "Resource Allocation",
            message: "I appreciate your follow-up. I'm currently optimizing resource allocation across multiple high-priority initiatives. Your project is on my radar and I'll circle back with you shortly. 📊",
            icon: "chart.bar.fill"
        ),
        AutoReplyTemplate(
            category: "Professional",
            title: "Stakeholder Alignment",
            message: "Thanks for reaching out! I'm in the process of aligning with key stakeholders to ensure we're all on the same page. This will help us move forward more efficiently. I'll update you soon! 🤝",
            icon: "person.3.fill"
        ),
        AutoReplyTemplate(
            category: "Professional",
            title: "Data Analysis",
            message: "Great timing! I'm currently deep in data analysis to make evidence-based decisions. I want to make sure we have all the insights before proceeding. Will get back to you with findings! 📈",
            icon: "chart.line.uptrend.xyaxis"
        ),
        
        // Technical Delays
        AutoReplyTemplate(
            category: "Technical",
            title: "System Integration",
            message: "Thanks for the reminder! I'm working through some complex system integration challenges. These things take time to get right, but I'm making steady progress. Updates coming soon! 💻",
            icon: "gearshape.2.fill"
        ),
        AutoReplyTemplate(
            category: "Technical",
            title: "Testing Phase",
            message: "I'm currently in an extensive testing phase to ensure everything works flawlessly. Quality assurance is crucial here. I'll have results for you shortly! 🧪",
            icon: "checkmark.shield.fill"
        ),
        AutoReplyTemplate(
            category: "Technical",
            title: "Code Optimization",
            message: "Working on it! I'm optimizing the codebase for better performance and scalability. This will pay off in the long run. I'll keep you posted on progress! ⚡",
            icon: "bolt.fill"
        ),
        AutoReplyTemplate(
            category: "Technical",
            title: "Debugging",
            message: "Thanks for checking! I've identified some edge cases that need attention. Debugging is in progress and I'm getting closer to a solution. Will update you soon! 🐛",
            icon: "ant.fill"
        ),
        
        // Creative Delays
        AutoReplyTemplate(
            category: "Creative",
            title: "Ideation Phase",
            message: "I'm in a creative ideation phase right now, exploring multiple concepts to find the perfect solution. The best ideas need time to develop! I'll share my vision soon. 💡",
            icon: "lightbulb.fill"
        ),
        AutoReplyTemplate(
            category: "Creative",
            title: "Design Iteration",
            message: "Thanks for following up! I'm iterating on the design to ensure it exceeds expectations. Great design takes time and refinement. Excited to show you what I'm working on! 🎨",
            icon: "paintbrush.fill"
        ),
        AutoReplyTemplate(
            category: "Creative",
            title: "Inspiration Gathering",
            message: "I'm currently gathering inspiration and researching best practices in the field. This groundwork will lead to a much stronger final product. Stay tuned! ✨",
            icon: "sparkles"
        ),
        
        // Academic Delays
        AutoReplyTemplate(
            category: "Academic",
            title: "Research Phase",
            message: "Thanks for the reminder! I'm in a deep research phase, reviewing relevant literature and sources. Thorough research is the foundation of quality work. I'll have something substantial soon! 📚",
            icon: "book.fill"
        ),
        AutoReplyTemplate(
            category: "Academic",
            title: "Peer Review",
            message: "I'm currently seeking peer feedback to ensure academic rigor. Multiple perspectives will strengthen the final submission. I'll update you once I've incorporated the feedback! 🎓",
            icon: "graduationcap.fill"
        ),
        AutoReplyTemplate(
            category: "Academic",
            title: "Methodology Refinement",
            message: "Working on it! I'm refining my methodology to ensure the approach is sound and defensible. This careful planning will lead to better results. Updates coming! 🔬",
            icon: "flask.fill"
        ),
        
        // Personal Delays
        AutoReplyTemplate(
            category: "Personal",
            title: "Wellness Priority",
            message: "Thanks for checking in! I'm prioritizing my wellness right now to ensure I can give this my full attention and best work. Self-care leads to better outcomes! I'll be back on this soon. 🧘",
            icon: "heart.fill"
        ),
        AutoReplyTemplate(
            category: "Personal",
            title: "Schedule Conflict",
            message: "I appreciate your patience! I'm managing some unexpected schedule conflicts, but I'm reorganizing my priorities to get back to this. Will update you with a timeline shortly! 📅",
            icon: "calendar"
        ),
        AutoReplyTemplate(
            category: "Personal",
            title: "Energy Management",
            message: "Thanks for understanding! I'm practicing energy management to ensure I tackle this when I'm at my peak performance. Quality work requires the right mental state! 🌟",
            icon: "bolt.heart.fill"
        ),
        
        // Vague but Professional
        AutoReplyTemplate(
            category: "Vague",
            title: "Process Optimization",
            message: "I'm currently optimizing my process to deliver the best possible results. These improvements will benefit the final outcome. I'll keep you in the loop! 🔄",
            icon: "arrow.triangle.2.circlepath"
        ),
        AutoReplyTemplate(
            category: "Vague",
            title: "Moving Parts",
            message: "There are several moving parts I'm coordinating right now. Once everything aligns, we'll be in great shape. I'll update you as things progress! 🎯",
            icon: "puzzlepiece.fill"
        ),
        AutoReplyTemplate(
            category: "Vague",
            title: "Final Touches",
            message: "I'm putting the final touches on this to make sure it's perfect. The details matter! You'll hear from me very soon with the completed work. ✨",
            icon: "wand.and.stars"
        ),
        AutoReplyTemplate(
            category: "Vague",
            title: "Almost There",
            message: "We're in the home stretch! Just working through a few last items to ensure everything is polished and professional. Thanks for your patience! 🏁",
            icon: "flag.checkered"
        )
    ]
    
    func getTemplates(for category: String) -> [AutoReplyTemplate] {
        if category == "All" {
            return templates
        }
        return templates.filter { $0.category == category }
    }
    
    func getCategories() -> [String] {
        var categories = Set(templates.map { $0.category })
        return ["All"] + Array(categories).sorted()
    }
}
