import SwiftUI

struct FavoritesView: View {
    @EnvironmentObject var viewModel: PinBoardViewModel
    @Environment(\.horizontalSizeClass) var horizontalSizeClass

    private var favorites: [QuotePin] {
        viewModel.pins.filter(\.isFavorite)
    }

    private var columnCount: Int {
        horizontalSizeClass == .regular ? 3 : 2
    }

    var body: some View {
        NavigationView {
            ZStack {
                Color.backgroundCream.ignoresSafeArea()

                VStack(spacing: 0) {
                    // Header
                    HStack {
                        VStack(alignment: .leading, spacing: 2) {
                            Text("Saved Pins")
                                .font(.system(size: horizontalSizeClass == .regular ? 34 : 28,
                                              weight: .bold, design: .serif))
                                .foregroundColor(.textDark)
                            Text("\(favorites.count) favourites")
                                .font(.subheadline).foregroundColor(.textMuted)
                        }
                        Spacer()
                        Image(systemName: "heart.fill")
                            .font(.title2)
                            .foregroundColor(.pastelPink)
                    }
                    .padding(.horizontal, horizontalSizeClass == .regular ? 32 : 20)
                    .padding(.top, 60)
                    .padding(.bottom, 16)

                    if favorites.isEmpty {
                        Spacer()
                        VStack(spacing: 16) {
                            Text("🤍").font(.system(size: 60))
                            Text("No favourites yet")
                                .font(.title3).fontWeight(.semibold).foregroundColor(.textDark)
                            Text("Tap the heart on any pin to save it here")
                                .font(.subheadline).foregroundColor(.textMuted)
                        }
                        Spacer()
                    } else {
                        ScrollView {
                            MasonryLayout(columns: columnCount, spacing: 12) {
                                ForEach(favorites) { pin in
                                    PinCardView(pin: pin)
                                        .environmentObject(viewModel)
                                }
                            }
                            .padding(.horizontal, horizontalSizeClass == .regular ? 32 : 16)
                            .padding(.bottom, 110)
                        }
                    }
                }
            }
            .navigationBarHidden(true)
        }
        .navigationViewStyle(.stack)
    }
}
