import Foundation

struct QuotePin: Identifiable, Codable {
    let id: UUID
    var imageData: Data?
    var quote: String
    var author: String
    var category: Category
    var isFavorite: Bool
    var dateAdded: Date
    var colorHex: String

    enum Category: String, Codable, CaseIterable {
        case study      = "Study"
        case mindset    = "Mindset"
        case goals      = "Goals"
        case wellness   = "Wellness"
        case inspiration = "Inspiration"

        var emoji: String {
            switch self {
            case .study:       return "📚"
            case .mindset:     return "🧠"
            case .goals:       return "🎯"
            case .wellness:    return "🌸"
            case .inspiration: return "✨"
            }
        }
    }

    init(
        id: UUID = UUID(),
        imageData: Data? = nil,
        quote: String,
        author: String = "",
        category: Category = .inspiration,
        isFavorite: Bool = false,
        dateAdded: Date = Date(),
        colorHex: String = PastelPalette.randomHex()
    ) {
        self.id = id
        self.imageData = imageData
        self.quote = quote
        self.author = author
        self.category = category
        self.isFavorite = isFavorite
        self.dateAdded = dateAdded
        self.colorHex = colorHex
    }
}

struct PastelPalette {
    static let hexValues = [
        "#FFD6E0", "#FFECB3", "#C8E6C9", "#B3E5FC",
        "#E1BEE7", "#F8BBD0", "#DCEDC8", "#B2EBF2",
        "#FFF9C4", "#F3E5F5", "#E8F5E9", "#FBE9E7"
    ]
    static func randomHex() -> String {
        hexValues.randomElement() ?? "#FFD6E0"
    }
}

extension QuotePin {
    static let builtIn: [QuotePin] = [

        // ── STUDY ──────────────────────────────────────────────────────────────
        QuotePin(quote: "The secret of getting ahead is getting started.",
                 author: "Mark Twain",           category: .study,       colorHex: "#FFD6E0"),
        QuotePin(quote: "Every expert was once a beginner.",
                 author: "",                      category: .study,       colorHex: "#FFECB3"),
        QuotePin(quote: "Your future self will thank you for studying today.",
                 author: "",                      category: .study,       colorHex: "#DCEDC8"),
        QuotePin(quote: "Education is not the filling of a pail, but the lighting of a fire.",
                 author: "W.B. Yeats",            category: .study,       colorHex: "#B3E5FC"),
        QuotePin(quote: "An investment in knowledge pays the best interest.",
                 author: "Benjamin Franklin",     category: .study,       colorHex: "#F8BBD0"),
        QuotePin(quote: "The more that you read, the more things you will know.",
                 author: "Dr. Seuss",             category: .study,       colorHex: "#FFF9C4"),
        QuotePin(quote: "Learning never exhausts the mind.",
                 author: "Leonardo da Vinci",     category: .study,       colorHex: "#E1BEE7"),
        QuotePin(quote: "Research shows that spaced repetition improves long-term retention by up to 200% compared to massed practice.",
                 author: "Cognitive Science",     category: .study,       colorHex: "#C8E6C9"),
        QuotePin(quote: "The brain rewires itself every time you learn something new — neuroplasticity means you are never too old to grow.",
                 author: "Neuroscience",          category: .study,       colorHex: "#B2EBF2"),
        QuotePin(quote: "Struggle is not a sign of failure — it is the feeling of your brain building new connections.",
                 author: "",                      category: .study,       colorHex: "#FBE9E7"),
        QuotePin(quote: "Curiosity is the engine of achievement.",
                 author: "Ken Robinson",          category: .study,       colorHex: "#FFD6E0"),
        QuotePin(quote: "It is not that I'm so smart. It's just that I stay with problems longer.",
                 author: "Albert Einstein",       category: .study,       colorHex: "#DCEDC8"),

        // ── MINDSET ───────────────────────────────────────────────────────────
        QuotePin(quote: "It always seems impossible until it's done.",
                 author: "Nelson Mandela",        category: .mindset,     colorHex: "#B3E5FC"),
        QuotePin(quote: "Believe you can and you're halfway there.",
                 author: "Theodore Roosevelt",    category: .mindset,     colorHex: "#C8E6C9"),
        QuotePin(quote: "Hard work beats talent when talent doesn't work hard.",
                 author: "Tim Notke",             category: .mindset,     colorHex: "#F3E5F5"),
        QuotePin(quote: "Whether you think you can, or you think you can't — you're right.",
                 author: "Henry Ford",            category: .mindset,     colorHex: "#FFD6E0"),
        QuotePin(quote: "In a growth mindset, challenges are exciting rather than threatening.",
                 author: "Carol Dweck",           category: .mindset,     colorHex: "#E1BEE7"),
        QuotePin(quote: "Studies show that believing your abilities can grow literally changes brain chemistry — mindset is biology.",
                 author: "Stanford Research",     category: .mindset,     colorHex: "#B2EBF2"),
        QuotePin(quote: "Fall seven times, stand up eight.",
                 author: "Japanese Proverb",      category: .mindset,     colorHex: "#FFECB3"),
        QuotePin(quote: "The obstacle is the way.",
                 author: "Marcus Aurelius",       category: .mindset,     colorHex: "#C8E6C9"),
        QuotePin(quote: "You don't have to be great to start, but you have to start to be great.",
                 author: "Zig Ziglar",            category: .mindset,     colorHex: "#F8BBD0"),
        QuotePin(quote: "Comparison is the thief of joy.",
                 author: "Theodore Roosevelt",    category: .mindset,     colorHex: "#FFF9C4"),
        QuotePin(quote: "The mind is everything. What you think, you become.",
                 author: "Buddha",                category: .mindset,     colorHex: "#FBE9E7"),
        QuotePin(quote: "Resilience is not a trait people have or don't have — it involves behaviours that anyone can learn.",
                 author: "APA Psychology",        category: .mindset,     colorHex: "#DCEDC8"),

        // ── GOALS ─────────────────────────────────────────────────────────────
        QuotePin(quote: "Dream big. Work hard. Stay focused.",
                 author: "",                      category: .goals,       colorHex: "#E1BEE7"),
        QuotePin(quote: "Small steps every day lead to big results.",
                 author: "",                      category: .goals,       colorHex: "#F8BBD0"),
        QuotePin(quote: "Be so good they can't ignore you.",
                 author: "Steve Martin",          category: .goals,       colorHex: "#FBE9E7"),
        QuotePin(quote: "A goal without a plan is just a wish.",
                 author: "Antoine de Saint-Exupéry", category: .goals,   colorHex: "#FFD6E0"),
        QuotePin(quote: "People with written goals are 42% more likely to achieve them than those who don't write them down.",
                 author: "Dominican University",  category: .goals,       colorHex: "#B3E5FC"),
        QuotePin(quote: "SMART goals — Specific, Measurable, Achievable, Relevant, Time-bound — are the architecture of ambition.",
                 author: "",                      category: .goals,       colorHex: "#C8E6C9"),
        QuotePin(quote: "You are never too old to set another goal or to dream a new dream.",
                 author: "C.S. Lewis",            category: .goals,       colorHex: "#FFECB3"),
        QuotePin(quote: "The difference between a dream and a goal is a deadline.",
                 author: "",                      category: .goals,       colorHex: "#FFF9C4"),
        QuotePin(quote: "Success is the sum of small efforts repeated day in and day out.",
                 author: "Robert Collier",        category: .goals,       colorHex: "#F3E5F5"),
        QuotePin(quote: "Done is better than perfect.",
                 author: "Sheryl Sandberg",       category: .goals,       colorHex: "#E8F5E9"),
        QuotePin(quote: "Energy flows where attention goes.",
                 author: "",                      category: .goals,       colorHex: "#FBE9E7"),
        QuotePin(quote: "The secret of change is to focus all your energy not on fighting the old, but on building the new.",
                 author: "Socrates",              category: .goals,       colorHex: "#B2EBF2"),

        // ── WELLNESS ──────────────────────────────────────────────────────────
        QuotePin(quote: "Progress, not perfection.",
                 author: "",                      category: .wellness,    colorHex: "#FFF9C4"),
        QuotePin(quote: "Take care of your mind — it's the only place you have to live.",
                 author: "",                      category: .wellness,    colorHex: "#E8F5E9"),
        QuotePin(quote: "Rest is not idleness — it is the work your nervous system does to consolidate memory and repair the body.",
                 author: "Sleep Science",         category: .wellness,    colorHex: "#F8BBD0"),
        QuotePin(quote: "Exercise produces BDNF — brain-derived neurotrophic factor — which acts like fertiliser for your neurons.",
                 author: "Neuroscience",          category: .wellness,    colorHex: "#C8E6C9"),
        QuotePin(quote: "Almost everything will work again if you unplug it for a few minutes — including you.",
                 author: "Anne Lamott",           category: .wellness,    colorHex: "#B3E5FC"),
        QuotePin(quote: "You can't pour from an empty cup. Take care of yourself first.",
                 author: "",                      category: .wellness,    colorHex: "#FFD6E0"),
        QuotePin(quote: "Gratitude rewires the brain: people who journal three good things daily show measurable increases in well-being after just two weeks.",
                 author: "Positive Psychology",  category: .wellness,    colorHex: "#FFECB3"),
        QuotePin(quote: "Deep breathing for 5 minutes activates the parasympathetic nervous system and lowers cortisol by up to 50%.",
                 author: "Stress Research",       category: .wellness,    colorHex: "#E1BEE7"),
        QuotePin(quote: "In the middle of difficulty lies opportunity — and in stillness lies clarity.",
                 author: "",                      category: .wellness,    colorHex: "#FFF9C4"),
        QuotePin(quote: "Be gentle with yourself. You are a child of the universe, no less than the trees and the stars.",
                 author: "Max Ehrmann",           category: .wellness,    colorHex: "#F3E5F5"),
        QuotePin(quote: "Joy is not the absence of pain but the presence of meaning.",
                 author: "Viktor Frankl",         category: .wellness,    colorHex: "#B2EBF2"),
        QuotePin(quote: "Nourish your roots and you will never fear the storms.",
                 author: "",                      category: .wellness,    colorHex: "#DCEDC8"),

        // ── INSPIRATION ───────────────────────────────────────────────────────
        QuotePin(quote: "You are capable of amazing things.",
                 author: "",                      category: .inspiration, colorHex: "#B2EBF2"),
        QuotePin(quote: "The universe is under no obligation to make sense to you.",
                 author: "Neil deGrasse Tyson",   category: .inspiration, colorHex: "#E1BEE7"),
        QuotePin(quote: "We are made of star stuff — every atom in your body was forged inside a star.",
                 author: "Carl Sagan",            category: .inspiration, colorHex: "#B3E5FC"),
        QuotePin(quote: "In the vastness of space and the immensity of time, it is my joy to share a planet and an epoch with you.",
                 author: "Carl Sagan",            category: .inspiration, colorHex: "#FFF9C4"),
        QuotePin(quote: "The most beautiful thing we can experience is the mysterious.",
                 author: "Albert Einstein",       category: .inspiration, colorHex: "#F8BBD0"),
        QuotePin(quote: "She believed she could, so she did.",
                 author: "",                      category: .inspiration, colorHex: "#FFD6E0"),
        QuotePin(quote: "Start where you are. Use what you have. Do what you can.",
                 author: "Arthur Ashe",           category: .inspiration, colorHex: "#C8E6C9"),
        QuotePin(quote: "The human brain contains roughly 86 billion neurons — you have more potential connections inside your skull than there are stars in the Milky Way.",
                 author: "Neuroscience",          category: .inspiration, colorHex: "#DCEDC8"),
        QuotePin(quote: "Creativity is intelligence having fun.",
                 author: "Albert Einstein",       category: .inspiration, colorHex: "#FFECB3"),
        QuotePin(quote: "You are not a drop in the ocean. You are the entire ocean in a drop.",
                 author: "Rumi",                  category: .inspiration, colorHex: "#FBE9E7"),
        QuotePin(quote: "What you seek is seeking you.",
                 author: "Rumi",                  category: .inspiration, colorHex: "#F3E5F5"),
        QuotePin(quote: "The only way to do great work is to love what you do.",
                 author: "Steve Jobs",            category: .inspiration, colorHex: "#E8F5E9"),
        QuotePin(quote: "Somewhere, something incredible is waiting to be known.",
                 author: "Sharon Begley",         category: .inspiration, colorHex: "#B2EBF2"),
        QuotePin(quote: "Act as if what you do makes a difference. It does.",
                 author: "William James",         category: .inspiration, colorHex: "#FFD6E0"),
    ]
}
