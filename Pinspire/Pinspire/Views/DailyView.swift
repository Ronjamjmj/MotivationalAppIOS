import SwiftUI

struct DailyView: View {
    @EnvironmentObject var viewModel: PinBoardViewModel
    @Environment(\.horizontalSizeClass) var horizontalSizeClass

    var body: some View {
        NavigationView {
            ZStack {
                LinearGradient(
                    colors: [Color(hex: "#FFF0F5"), Color(hex: "#EDE7F6")],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .ignoresSafeArea()

                ScrollView {
                    if horizontalSizeClass == .regular {
                        // iPad: two-column side-by-side layout
                        VStack(spacing: 32) {
                            headerSection
                            HStack(alignment: .top, spacing: 24) {
                                dailyQuoteCard
                                    .frame(maxWidth: .infinity)
                                VStack(spacing: 24) {
                                    streakSection
                                    randomInspire
                                }
                                .frame(maxWidth: .infinity)
                            }
                        }
                        .padding(32)
                        .padding(.top, 20)
                    } else {
                        // iPhone: original single-column
                        VStack(spacing: 32) {
                            headerSection
                            dailyQuoteCard
                            streakSection
                            randomInspire
                        }
                        .padding(24)
                        .padding(.top, 20)
                    }
                }
            }
            .navigationBarHidden(true)
        }
        .navigationViewStyle(.stack)
    }

    // MARK: Header
    private var headerSection: some View {
        VStack(spacing: 6) {
            Text("✨ Daily Motivation")
                .font(.system(size: horizontalSizeClass == .regular ? 32 : 26,
                              weight: .bold, design: .serif))
                .foregroundColor(.textDark)
            Text(Date().formatted(date: .complete, time: .omitted))
                .font(.subheadline)
                .foregroundColor(.textMuted)
        }
    }

    // MARK: Daily quote card
    private var dailyQuoteCard: some View {
        VStack(spacing: 20) {
            if let pin = viewModel.dailyQuote {
                ZStack {
                    if let data = pin.imageData, let uiImage = UIImage(data: data) {
                        Image(uiImage: uiImage)
                            .resizable()
                            .scaledToFill()
                            .frame(height: horizontalSizeClass == .regular ? 380 : 300)
                            .clipped()
                            .overlay(
                                LinearGradient(
                                    colors: [.black.opacity(0.1), .black.opacity(0.5)],
                                    startPoint: .top,
                                    endPoint: .bottom
                                )
                            )
                    } else {
                        LinearGradient(
                            colors: [Color(hex: pin.colorHex), Color(hex: pin.colorHex).opacity(0.6)],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                        .frame(height: horizontalSizeClass == .regular ? 340 : 260)
                    }

                    VStack(spacing: 12) {
                        Text("Quote of the Day")
                            .font(.caption)
                            .fontWeight(.semibold)
                            .foregroundColor(.white.opacity(0.8))
                            .tracking(1.5)
                            .textCase(.uppercase)

                        Text("\"\(pin.quote)\"")
                            .font(.system(size: horizontalSizeClass == .regular ? 24 : 20,
                                          weight: .medium, design: .serif))
                            .foregroundColor(.white)
                            .multilineTextAlignment(.center)
                            .padding(.horizontal)

                        if !pin.author.isEmpty {
                            Text("— \(pin.author)")
                                .font(.subheadline)
                                .foregroundColor(.white.opacity(0.8))
                        }

                        Text(pin.category.emoji + " " + pin.category.rawValue)
                            .font(.caption)
                            .padding(.horizontal, 12)
                            .padding(.vertical, 5)
                            .background(Color.white.opacity(0.2))
                            .cornerRadius(10)
                            .foregroundColor(.white)
                    }
                    .padding(24)
                }
                .cornerRadius(24)
                .shadow(color: .pastelPurple.opacity(0.3), radius: 16, x: 0, y: 8)
            }
        }
    }

    // MARK: Streak
    private var streakSection: some View {
        HStack(spacing: 16) {
            streakBadge(icon: "🔥", value: "\(viewModel.streakCount)", label: "Day Streak")
            streakBadge(icon: "📌", value: "\(viewModel.pins.count)", label: "Total Pins")
            streakBadge(icon: "❤️", value: "\(viewModel.pins.filter(\.isFavorite).count)", label: "Favourites")
        }
    }

    private func streakBadge(icon: String, value: String, label: String) -> some View {
        VStack(spacing: 4) {
            Text(icon).font(.title2)
            Text(value)
                .font(.title3).fontWeight(.bold).foregroundColor(.textDark)
            Text(label)
                .font(.caption).foregroundColor(.textMuted)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 16)
        .background(Color.white.opacity(0.7))
        .cornerRadius(18)
        .shadow(color: .black.opacity(0.05), radius: 6, x: 0, y: 2)
    }

    // MARK: Random inspire
    private var randomInspire: some View {
        VStack(alignment: .leading, spacing: 14) {
            Text("Need a boost?")
                .font(.headline).foregroundColor(.textDark)

            let randomPins = viewModel.pins.shuffled().prefix(3)
            ForEach(Array(randomPins)) { pin in
                HStack(alignment: .top, spacing: 12) {
                    RoundedRectangle(cornerRadius: 4)
                        .fill(Color(hex: pin.colorHex))
                        .frame(width: 4)

                    VStack(alignment: .leading, spacing: 2) {
                        Text(pin.quote)
                            .font(.system(size: 14, design: .serif))
                            .foregroundColor(.textDark)
                            .lineLimit(3)
                        if !pin.author.isEmpty {
                            Text("— \(pin.author)")
                                .font(.caption).foregroundColor(.textMuted)
                        }
                    }
                }
                .padding(14)
                .background(Color.white.opacity(0.7))
                .cornerRadius(14)
            }
        }
    }
}
