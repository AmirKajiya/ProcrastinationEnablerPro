import Foundation

struct Excuse: Identifiable {
    let id = UUID()
    let text: String
    let scientificBasis: String
}

class ExcuseGenerator {
    static let shared = ExcuseGenerator()
    
    private let excusesByType: [TaskType: [Excuse]] = [
        .work: [
            Excuse(text: "Mercury is in retrograde, which studies show can affect digital communication systems by up to 47%.",
                   scientificBasis: "Astrological interference patterns"),
            Excuse(text: "My circadian rhythm is currently in a productivity trough. Research indicates peak performance occurs 3.7 hours from now.",
                   scientificBasis: "Chronobiology optimization"),
            Excuse(text: "I'm experiencing decision fatigue. Studies show that willpower is a finite resource that depletes throughout the day.",
                   scientificBasis: "Ego depletion theory"),
            Excuse(text: "The barometric pressure is suboptimal for cognitive tasks. A 2019 study linked atmospheric pressure to mental performance.",
                   scientificBasis: "Environmental psychology"),
            Excuse(text: "I'm in a strategic procrastination phase. Research suggests that structured procrastination can enhance creative problem-solving.",
                   scientificBasis: "Incubation effect")
        ],
        .homework: [
            Excuse(text: "My brain needs more time for memory consolidation. Sleep studies show that learning improves with delayed recall.",
                   scientificBasis: "Spacing effect in cognitive psychology"),
            Excuse(text: "I'm waiting for my prefrontal cortex to fully activate. Neuroscience indicates peak cognitive function occurs later in the day.",
                   scientificBasis: "Neurological optimization"),
            Excuse(text: "The ambient temperature is 2°C outside my optimal cognitive range. Studies show temperature affects academic performance.",
                   scientificBasis: "Thermal comfort research"),
            Excuse(text: "I'm experiencing information overload. Research suggests the brain needs processing time between learning sessions.",
                   scientificBasis: "Cognitive load theory"),
            Excuse(text: "My glucose levels are suboptimal for complex thinking. Studies link blood sugar to academic performance.",
                   scientificBasis: "Metabolic psychology")
        ],
        .exercise: [
            Excuse(text: "My muscle fibers haven't completed their recovery cycle. Sports science recommends 48-72 hours between intense sessions.",
                   scientificBasis: "Exercise physiology"),
            Excuse(text: "The air quality index is elevated. Studies show that poor air quality reduces athletic performance by up to 15%.",
                   scientificBasis: "Environmental health research"),
            Excuse(text: "My cortisol levels are elevated from stress. Research indicates that high cortisol impairs muscle recovery.",
                   scientificBasis: "Endocrinology"),
            Excuse(text: "I'm in an anabolic rest phase. Bodybuilding science shows that muscles grow during rest, not during exercise.",
                   scientificBasis: "Muscle hypertrophy research"),
            Excuse(text: "The lunar cycle is affecting my energy levels. Some studies suggest gravitational effects on human physiology.",
                   scientificBasis: "Chronobiology")
        ],
        .cleaning: [
            Excuse(text: "I'm allowing beneficial bacteria to establish a healthy microbiome. Research shows that excessive cleaning can harm immune systems.",
                   scientificBasis: "Hygiene hypothesis"),
            Excuse(text: "Clutter has been linked to enhanced creativity in multiple studies. I'm optimizing my environment for innovation.",
                   scientificBasis: "Environmental psychology"),
            Excuse(text: "I'm conducting a longitudinal study on dust accumulation patterns. Science requires patience.",
                   scientificBasis: "Experimental methodology"),
            Excuse(text: "My dopamine reward system needs to be primed. Studies show that cleaning is more effective after positive mood induction.",
                   scientificBasis: "Behavioral psychology"),
            Excuse(text: "I'm waiting for the optimal moon phase. Some research suggests lunar cycles affect human behavior patterns.",
                   scientificBasis: "Lunar effect studies")
        ],
        .meeting: [
            Excuse(text: "I'm experiencing Zoom fatigue. Research shows that virtual meetings cause 4x more cognitive strain than in-person interactions.",
                   scientificBasis: "Digital communication psychology"),
            Excuse(text: "My social battery is depleted. Psychological studies confirm that introverts need recovery time between social interactions.",
                   scientificBasis: "Personality psychology"),
            Excuse(text: "I'm in a deep work state. Research shows that context-switching can reduce productivity by up to 40%.",
                   scientificBasis: "Attention residue theory"),
            Excuse(text: "My mirror neurons are fatigued from excessive empathy. Neuroscience shows that social cognition is metabolically expensive.",
                   scientificBasis: "Social neuroscience"),
            Excuse(text: "I'm experiencing meeting-induced temporal displacement. Studies show that excessive meetings fragment productive time.",
                   scientificBasis: "Time management research")
        ],
        .email: [
            Excuse(text: "I'm batching my communications for efficiency. Research shows that checking email constantly reduces productivity by 40%.",
                   scientificBasis: "Attention management theory"),
            Excuse(text: "My response quality improves with reflection time. Studies indicate that delayed responses are more thoughtful.",
                   scientificBasis: "Communication psychology"),
            Excuse(text: "I'm avoiding email-induced anxiety. Research links constant email checking to elevated cortisol levels.",
                   scientificBasis: "Stress psychology"),
            Excuse(text: "I'm in a designated deep work block. Studies show that uninterrupted focus periods enhance cognitive performance.",
                   scientificBasis: "Flow state research"),
            Excuse(text: "My typing accuracy decreases with fatigue. Ergonomic studies recommend regular breaks from keyboard work.",
                   scientificBasis: "Occupational health research")
        ],
        .socialEvent: [
            Excuse(text: "I'm experiencing social anticipatory anxiety. Research shows that introverts need preparation time before social events.",
                   scientificBasis: "Social psychology"),
            Excuse(text: "My oxytocin levels are depleted. Neuroscience indicates that social bonding requires adequate neurochemical reserves.",
                   scientificBasis: "Neuroendocrinology"),
            Excuse(text: "I'm in a solitude restoration phase. Studies show that alone time is essential for psychological well-being.",
                   scientificBasis: "Self-determination theory"),
            Excuse(text: "My facial muscles are fatigued from excessive smiling. Research shows that emotional labor is physically exhausting.",
                   scientificBasis: "Emotional labor studies"),
            Excuse(text: "I'm experiencing social jet lag. Studies indicate that disrupting social routines affects circadian rhythms.",
                   scientificBasis: "Chronobiology")
        ],
        .cooking: [
            Excuse(text: "My olfactory receptors are oversaturated. Research shows that smell fatigue affects culinary decision-making.",
                   scientificBasis: "Sensory psychology"),
            Excuse(text: "I'm practicing intermittent fasting. Studies show that meal timing affects metabolic health more than meal content.",
                   scientificBasis: "Nutritional science"),
            Excuse(text: "My fine motor skills are suboptimal. Research indicates that dexterity varies throughout the day.",
                   scientificBasis: "Motor control studies"),
            Excuse(text: "I'm waiting for my appetite hormones to regulate. Studies show that ghrelin and leptin need time to balance.",
                   scientificBasis: "Endocrinology"),
            Excuse(text: "The kitchen's feng shui is misaligned. Some studies suggest environmental factors affect culinary creativity.",
                   scientificBasis: "Environmental psychology")
        ],
        .shopping: [
            Excuse(text: "I'm experiencing decision paralysis. Research shows that too many choices lead to decision fatigue.",
                   scientificBasis: "Choice overload theory"),
            Excuse(text: "My impulse control is depleted. Studies indicate that willpower is a finite resource that needs replenishment.",
                   scientificBasis: "Ego depletion research"),
            Excuse(text: "I'm waiting for optimal pricing algorithms. Research shows that dynamic pricing varies throughout the day.",
                   scientificBasis: "Behavioral economics"),
            Excuse(text: "My reward prediction error is miscalibrated. Neuroscience shows that shopping satisfaction requires proper dopamine regulation.",
                   scientificBasis: "Neuroeconomics"),
            Excuse(text: "I'm practicing minimalism. Studies link reduced consumption to increased life satisfaction.",
                   scientificBasis: "Positive psychology")
        ],
        .phoneCall: [
            Excuse(text: "I'm experiencing phone anxiety. Research shows that 76% of millennials avoid phone calls due to social anxiety.",
                   scientificBasis: "Communication psychology"),
            Excuse(text: "My auditory processing is fatigued. Studies show that phone conversations require more cognitive effort than face-to-face talks.",
                   scientificBasis: "Cognitive psychology"),
            Excuse(text: "I'm in a text-based communication preference phase. Research indicates that asynchronous communication reduces stress.",
                   scientificBasis: "Digital communication studies"),
            Excuse(text: "My vocal cords need rest. Voice science shows that excessive talking can cause vocal fatigue.",
                   scientificBasis: "Speech pathology"),
            Excuse(text: "I'm experiencing electromagnetic sensitivity. Some studies suggest that phone radiation affects cognitive function.",
                   scientificBasis: "Environmental health research")
        ]
    ]
    
    func generateExcuse(for taskType: TaskType) -> Excuse {
        let excuses = excusesByType[taskType] ?? []
        return excuses.randomElement() ?? Excuse(text: "I need more time to optimize my approach.", scientificBasis: "General productivity research")
    }
    
    func getAllExcuses(for taskType: TaskType) -> [Excuse] {
        return excusesByType[taskType] ?? []
    }
}
