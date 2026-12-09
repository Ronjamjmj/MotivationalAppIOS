import Foundation
import UserNotifications

class PinBoardViewModel: ObservableObject {
    @Published var pins: [QuotePin] = []
    @Published var selectedCategory: QuotePin.Category? = nil
    @Published var searchText: String = ""
    @Published var showFavoritesOnly: Bool = false
    @Published var dailyQuote: QuotePin? = nil
    @Published var streakCount: Int = 0

    private let pinsKey     = "saved_pins"
    private let streakKey   = "streak_count"
    private let lastOpenKey = "last_open_date"

    var filteredPins: [QuotePin] {
        pins.filter { pin in
            let matchesCategory  = selectedCategory == nil || pin.category == selectedCategory
            let matchesFavorite  = !showFavoritesOnly || pin.isFavorite
            let matchesSearch    = searchText.isEmpty
                || pin.quote.localizedCaseInsensitiveContains(searchText)
                || pin.author.localizedCaseInsensitiveContains(searchText)
            return matchesCategory && matchesFavorite && matchesSearch
        }
    }

    init() {
        loadPins()
        updateStreak()
        setDailyQuote()
        requestNotificationPermission()
    }

    // MARK: - Persistence

    func loadPins() {
        if let data    = UserDefaults.standard.data(forKey: pinsKey),
           let decoded = try? JSONDecoder().decode([QuotePin].self, from: data) {
            // Merge any builtIn quotes the user doesn't have yet (identified by quote text)
            let existingQuotes = Set(decoded.map(\.quote))
            let newBuiltIns    = QuotePin.builtIn.filter { !existingQuotes.contains($0.quote) }
            pins = decoded + newBuiltIns
            if !newBuiltIns.isEmpty { savePins() }
        } else {
            pins = QuotePin.builtIn
            savePins()
        }
    }

    func savePins() {
        if let encoded = try? JSONEncoder().encode(pins) {
            UserDefaults.standard.set(encoded, forKey: pinsKey)
        }
    }

    // MARK: - CRUD

    func addPin(_ pin: QuotePin) {
        pins.insert(pin, at: 0)
        savePins()
    }

    func deletePin(_ pin: QuotePin) {
        pins.removeAll { $0.id == pin.id }
        savePins()
    }

    func toggleFavorite(_ pin: QuotePin) {
        guard let index = pins.firstIndex(where: { $0.id == pin.id }) else { return }
        pins[index].isFavorite.toggle()
        savePins()
    }

    func updatePin(_ pin: QuotePin) {
        guard let index = pins.firstIndex(where: { $0.id == pin.id }) else { return }
        pins[index] = pin
        savePins()
    }

    // MARK: - Daily Quote

    private func setDailyQuote() {
        let dayOfYear = Calendar.current.ordinality(of: .day, in: .year, for: Date()) ?? 1
        let pool = pins.isEmpty ? QuotePin.builtIn : pins
        dailyQuote = pool[dayOfYear % pool.count]
    }

    // MARK: - Streak

    private func updateStreak() {
        let today   = Calendar.current.startOfDay(for: Date())
        let stored  = UserDefaults.standard.object(forKey: lastOpenKey) as? Date
        let count   = UserDefaults.standard.integer(forKey: streakKey)

        if let last = stored {
            let lastDay = Calendar.current.startOfDay(for: last)
            let diff    = Calendar.current.dateComponents([.day], from: lastDay, to: today).day ?? 0
            streakCount = diff == 1 ? count + 1 : (diff == 0 ? count : 1)
        } else {
            streakCount = 1
        }

        UserDefaults.standard.set(today, forKey: lastOpenKey)
        UserDefaults.standard.set(streakCount, forKey: streakKey)
    }

    // MARK: - Notifications

    private func requestNotificationPermission() {
        UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .sound]) { granted, _ in
            if granted { self.scheduleDailyReminder() }
        }
    }

    func scheduleDailyReminder() {
        UNUserNotificationCenter.current().removeAllPendingNotificationRequests()
        let content      = UNMutableNotificationContent()
        content.title    = "Time to get inspired ✨"
        content.body     = dailyQuote?.quote ?? "Open your board and find your motivation for today."
        content.sound    = .default

        var components   = DateComponents()
        components.hour  = 9
        components.minute = 0
        let trigger      = UNCalendarNotificationTrigger(dateMatching: components, repeats: true)
        let request      = UNNotificationRequest(identifier: "daily_motivation", content: content, trigger: trigger)
        UNUserNotificationCenter.current().add(request)
    }
}
