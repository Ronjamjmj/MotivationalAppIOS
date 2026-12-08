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
        QuotePin(quote: "The secret of getting ahead is getting started.", author: "Mark Twain",        category: .study,       colorHex: "#FFD6E0"),
        QuotePin(quote: "It always seems impossible until it's done.",       author: "Nelson Mandela",  category: .mindset,     colorHex: "#B3E5FC"),
        QuotePin(quote: "Believe you can and you're halfway there.",         author: "T. Roosevelt",    category: .mindset,     colorHex: "#C8E6C9"),
        QuotePin(quote: "Dream big. Work hard. Stay focused.",               author: "",                category: .goals,       colorHex: "#E1BEE7"),
        QuotePin(quote: "Every expert was once a beginner.",                 author: "",                category: .study,       colorHex: "#FFECB3"),
        QuotePin(quote: "Small steps every day lead to big results.",        author: "",                category: .goals,       colorHex: "#F8BBD0"),
        QuotePin(quote: "Your future self will thank you for studying today.", author: "",              category: .study,       colorHex: "#DCEDC8"),
        QuotePin(quote: "Progress, not perfection.",                         author: "",                category: .wellness,    colorHex: "#FFF9C4"),
        QuotePin(quote: "You are capable of amazing things.",                author: "",                category: .inspiration, colorHex: "#B2EBF2"),
        QuotePin(quote: "Hard work beats talent when talent doesn't work hard.", author: "Tim Notke",   category: .mindset,     colorHex: "#F3E5F5"),
        QuotePin(quote: "Be so good they can't ignore you.",                 author: "Steve Martin",    category: .goals,       colorHex: "#FBE9E7"),
        QuotePin(quote: "Take care of your mind — it's the only place you have to live.", author: "",  category: .wellness,    colorHex: "#E8F5E9"),
    ]
}
