import SwiftUI

// MARK: - Coach prompt model
private struct CoachPrompt: Identifiable {
    let id = UUID()
    let question: String
    let followUp: String
    let emoji: String
}

struct CoachView: View {
    @EnvironmentObject var viewModel: PinBoardViewModel
    @Environment(\.horizontalSizeClass) var horizontalSizeClass

    // Current reflection step
    @State private var currentPromptIndex = 0
    @State private var userAnswer = ""
    @State private var answers: [String] = []
    @State private var showSummary = false
    @State private var motivationBoost: QuotePin? = nil
    @State private var selectedMood: Mood? = nil
    @State private var phase: Phase = .moodCheck

    // MARK: - Enums
    enum Phase { case moodCheck, reflection, summary }

    enum Mood: String, CaseIterable {
        case great   = "Great 🌟"
        case okay    = "Okay 😊"
        case low     = "Low 😔"
        case stuck   = "Stuck 😶"
        case anxious = "Anxious 😰"

        var color: Color {
            switch self {
            case .great:   return Color(hex: "#C8E6C9")
            case .okay:    return Color(hex: "#FFF9C4")
            case .low:     return Color(hex: "#B3E5FC")
            case .stuck:   return Color(hex: "#E1BEE7")
            case .anxious: return Color(hex: "#FFD6E0")
            }
        }

        var prompts: [CoachPrompt] {
            switch self {
            case .great:
                return [
                    CoachPrompt(question: "What made today feel great so far?",
                                followUp: "Notice that — you created that feeling.",
                                emoji: "🌟"),
                    CoachPrompt(question: "What is one thing you want to protect or keep doing?",
                                followUp: "Naming it makes it real.",
                                emoji: "🛡️"),
                    CoachPrompt(question: "Who could you encourage or lift up today?",
                                followUp: "Energy shared multiplies.",
                                emoji: "💛"),
                ]
            case .okay:
                return [
                    CoachPrompt(question: "What is one small thing you are proud of this week?",
                                followUp: "Even tiny wins compound.",
                                emoji: "🏅"),
                    CoachPrompt(question: "What would make today feel 10% better?",
                                followUp: "Small shifts, not giant leaps.",
                                emoji: "📈"),
                    CoachPrompt(question: "What is something you have been putting off that would bring relief?",
                                followUp: "Starting is the hardest part.",
                                emoji: "🚀"),
                ]
            case .low:
                return [
                    CoachPrompt(question: "What is one thing — however small — that went right today?",
                                followUp: "Your brain is wired to find the bad. Override it.",
                                emoji: "🌱"),
                    CoachPrompt(question: "What do you need right now — rest, movement, connection, or stillness?",
                                followUp: "Listening to yourself is strength.",
                                emoji: "🫶"),
                    CoachPrompt(question: "If your best friend were feeling this way, what would you say to them?",
                                followUp: "Now say that to yourself.",
                                emoji: "💬"),
                ]
            case .stuck:
                return [
                    CoachPrompt(question: "What exactly feels stuck — is it a task, a decision, or a feeling?",
                                followUp: "Naming it shrinks it.",
                                emoji: "🔍"),
                    CoachPrompt(question: "What is the smallest possible first step you could take in the next 10 minutes?",
                                followUp: "Action breaks the freeze.",
                                emoji: "🔓"),
                    CoachPrompt(question: "What would you do if you knew you couldn't fail?",
                                followUp: "That answer is your compass.",
                                emoji: "🧭"),
                ]
            case .anxious:
                return [
                    CoachPrompt(question: "Take three slow breaths now. What do you notice in your body?",
                                followUp: "Deep breathing lowers cortisol — this is science, not magic.",
                                emoji: "🌬️"),
                    CoachPrompt(question: "What is the specific worry? Write it out.",
                                followUp: "Externalising a worry reduces its perceived size.",
                                emoji: "📝"),
                    CoachPrompt(question: "What is actually in your control right now?",
                                followUp: "Focus only there. The rest is noise.",
                                emoji: "🎯"),
                ]
            }
        }
    }

    private var currentPrompts: [CoachPrompt] {
        selectedMood?.prompts ?? []
    }

    private var currentPrompt: CoachPrompt? {
        guard currentPromptIndex < currentPrompts.count else { return nil }
        return currentPrompts[currentPromptIndex]
    }

    // MARK: - Body
    var body: some View {
        NavigationView {
            ZStack {
                LinearGradient(
                    colors: [Color(hex: "#F0F4FF"), Color(hex: "#FDE8F5")],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .ignoresSafeArea()

                ScrollView {
                    VStack(spacing: 28) {
                        headerView

                        switch phase {
                        case .moodCheck:  moodCheckView
                        case .reflection: reflectionView
                        case .summary:    summaryView
                        }
                    }
                    .padding(horizontalSizeClass == .regular ? 40 : 24)
                    .padding(.top, 20)
                    .frame(maxWidth: horizontalSizeClass == .regular ? 680 : .infinity)
                    .frame(maxWidth: .infinity)
                }
            }
            .navigationBarHidden(true)
        }
        .navigationViewStyle(.stack)
    }

    // MARK: Header
    private var headerView: some View {
        VStack(spacing: 6) {
            Text("🧭 Motivation Coach")
                .font(.system(size: horizontalSizeClass == .regular ? 32 : 26,
                              weight: .bold, design: .serif))
                .foregroundColor(.textDark)
            Text("A quiet space to find your why")
                .font(.subheadline)
                .foregroundColor(.textMuted)
        }
    }

    // MARK: Mood check
    private var moodCheckView: some View {
        VStack(spacing: 20) {
            Text("How are you feeling right now?")
                .font(.title3).fontWeight(.semibold)
                .foregroundColor(.textDark)
                .multilineTextAlignment(.center)

            let columns = horizontalSizeClass == .regular
                ? [GridItem(.flexible()), GridItem(.flexible()), GridItem(.flexible())]
                : [GridItem(.flexible()), GridItem(.flexible())]

            LazyVGrid(columns: columns, spacing: 12) {
                ForEach(Mood.allCases, id: \.self) { mood in
                    Button {
                        withAnimation(.spring(response: 0.35)) {
                            selectedMood = mood
                            answers = []
                            currentPromptIndex = 0
                            userAnswer = ""
                            phase = .reflection
                        }
                    } label: {
                        Text(mood.rawValue)
                            .font(.subheadline).fontWeight(.medium)
                            .foregroundColor(.textDark)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 18)
                            .background(mood.color)
                            .cornerRadius(16)
                            .shadow(color: .black.opacity(0.06), radius: 5, x: 0, y: 2)
                    }
                    .buttonStyle(.plain)
                }
            }

            scienceTip
        }
    }

    // MARK: Reflection
    private var reflectionView: some View {
        VStack(spacing: 24) {
            // Progress dots
            HStack(spacing: 8) {
                ForEach(0..<currentPrompts.count, id: \.self) { i in
                    Circle()
                        .fill(i <= currentPromptIndex ? Color.pastelPurple : Color.pastelPurple.opacity(0.25))
                        .frame(width: 8, height: 8)
                        .animation(.spring(), value: currentPromptIndex)
                }
            }

            if let prompt = currentPrompt {
                // Question card
                VStack(spacing: 12) {
                    Text(prompt.emoji)
                        .font(.system(size: 44))
                    Text(prompt.question)
                        .font(.system(size: 20, weight: .semibold, design: .serif))
                        .foregroundColor(.textDark)
                        .multilineTextAlignment(.center)
                    Text(prompt.followUp)
                        .font(.footnote)
                        .foregroundColor(.textMuted)
                        .multilineTextAlignment(.center)
                        .italic()
                }
                .padding(24)
                .frame(maxWidth: .infinity)
                .background(Color.white.opacity(0.75))
                .cornerRadius(22)
                .shadow(color: .black.opacity(0.06), radius: 10, x: 0, y: 4)

                // Text input
                VStack(alignment: .leading, spacing: 8) {
                    Text("Your answer (optional)")
                        .font(.caption)
                        .foregroundColor(.textMuted)
                    TextEditor(text: $userAnswer)
                        .frame(minHeight: 100)
                        .padding(10)
                        .background(Color.white.opacity(0.85))
                        .cornerRadius(14)
                        .font(.system(size: 15, design: .serif))
                        .foregroundColor(.textDark)
                }

                // Next / Finish
                Button {
                    withAnimation {
                        answers.append(userAnswer)
                        userAnswer = ""
                        if currentPromptIndex + 1 < currentPrompts.count {
                            currentPromptIndex += 1
                        } else {
                            let mood = selectedMood
                                motivationBoost = viewModel.pins
                                    .filter { pin in mood.map { matchesMood(pin, mood: $0) } ?? true }
                                    .randomElement() ?? viewModel.pins.randomElement()
                            phase = .summary
                        }
                    }
                } label: {
                    Text(currentPromptIndex + 1 < currentPrompts.count ? "Next →" : "See my boost ✨")
                        .fontWeight(.semibold)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 16)
                        .background(LinearGradient.pinGradient)
                        .cornerRadius(18)
                        .shadow(color: .pastelPink.opacity(0.4), radius: 10, x: 0, y: 5)
                }
                .buttonStyle(.plain)

                // Back to mood
                Button {
                    withAnimation { phase = .moodCheck }
                } label: {
                    Text("← Change mood")
                        .font(.caption)
                        .foregroundColor(.textMuted)
                }
            }
        }
    }

    // MARK: Summary
    private var summaryView: some View {
        VStack(spacing: 24) {
            Text("✅ Reflection complete")
                .font(.title3).fontWeight(.bold)
                .foregroundColor(.textDark)

            // Answers recap
            if answers.contains(where: { !$0.trimmingCharacters(in: .whitespaces).isEmpty }) {
                VStack(alignment: .leading, spacing: 12) {
                    Text("What you wrote")
                        .font(.caption).fontWeight(.semibold)
                        .foregroundColor(.textMuted)
                        .textCase(.uppercase)
                        .tracking(1)

                    ForEach(Array(zip(currentPrompts, answers)), id: \.0.id) { prompt, answer in
                        if !answer.trimmingCharacters(in: .whitespaces).isEmpty {
                            VStack(alignment: .leading, spacing: 4) {
                                Text(prompt.emoji + " " + prompt.question)
                                    .font(.caption).foregroundColor(.textMuted)
                                Text(answer)
                                    .font(.system(size: 14, design: .serif))
                                    .foregroundColor(.textDark)
                            }
                            .padding(14)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .background(Color.white.opacity(0.7))
                            .cornerRadius(14)
                        }
                    }
                }
            }

            // Motivation boost quote
            if let pin = motivationBoost {
                VStack(spacing: 10) {
                    Text("Your motivation boost")
                        .font(.caption).fontWeight(.semibold)
                        .foregroundColor(.textMuted)
                        .textCase(.uppercase)
                        .tracking(1)

                    VStack(spacing: 10) {
                        Text(pin.category.emoji)
                            .font(.title)
                        Text("\"\(pin.quote)\"")
                            .font(.system(size: 17, weight: .medium, design: .serif))
                            .foregroundColor(.textDark)
                            .multilineTextAlignment(.center)
                        if !pin.author.isEmpty {
                            Text("— \(pin.author)")
                                .font(.caption)
                                .foregroundColor(.textMuted)
                        }
                    }
                    .padding(20)
                    .frame(maxWidth: .infinity)
                    .background(
                        LinearGradient(
                            colors: [Color(hex: pin.colorHex), Color(hex: pin.colorHex).opacity(0.5)],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .cornerRadius(20)
                    .shadow(color: .black.opacity(0.07), radius: 10, x: 0, y: 4)
                }
            }

            // Start over
            Button {
                withAnimation(.spring(response: 0.35)) {
                    phase = .moodCheck
                    selectedMood = nil
                    answers = []
                    currentPromptIndex = 0
                    userAnswer = ""
                    motivationBoost = nil
                }
            } label: {
                Text("Start a new session")
                    .fontWeight(.semibold)
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 16)
                    .background(LinearGradient.pinGradient)
                    .cornerRadius(18)
                    .shadow(color: .pastelPink.opacity(0.4), radius: 10, x: 0, y: 5)
            }
            .buttonStyle(.plain)
        }
    }

    // MARK: Science tip card
    private var scienceTip: some View {
        let tips = [
            ("🧠", "Self-reflection activates the prefrontal cortex, increasing clarity and decision-making ability."),
            ("💡", "Writing down your feelings reduces amygdala reactivity — it literally calms your brain."),
            ("🔬", "Studies show that naming an emotion reduces its intensity by up to 50%."),
            ("🌱", "Motivation follows action, not the other way around. Start small — the feeling comes after."),
        ]
        let tip = tips[Calendar.current.ordinality(of: .day, in: .year, for: Date())! % tips.count]

        return HStack(alignment: .top, spacing: 12) {
            Text(tip.0).font(.title3)
            Text(tip.1)
                .font(.caption)
                .foregroundColor(.textMuted)
                .italic()
        }
        .padding(16)
        .background(Color.white.opacity(0.6))
        .cornerRadius(14)
    }

    private func matchesMood(_ pin: QuotePin, mood: Mood) -> Bool {
        switch mood {
        case .great:   return pin.category == .inspiration || pin.category == .goals
        case .okay:    return pin.category == .goals || pin.category == .mindset
        case .low:     return pin.category == .wellness || pin.category == .inspiration
        case .stuck:   return pin.category == .mindset || pin.category == .goals
        case .anxious: return pin.category == .wellness || pin.category == .mindset
        }
    }
}
