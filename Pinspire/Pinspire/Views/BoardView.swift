import SwiftUI
import PhotosUI

struct BoardView: View {
    @EnvironmentObject var viewModel: PinBoardViewModel
    @Environment(\.horizontalSizeClass) var horizontalSizeClass
    @State private var showAddPin = false

    private var columnCount: Int {
        horizontalSizeClass == .regular ? 3 : 2
    }

    var body: some View {
        NavigationView {
            ZStack(alignment: .bottomTrailing) {
                Color.backgroundCream.ignoresSafeArea()

                VStack(spacing: 0) {
                    headerView
                    categoryScrollView
                    searchBar

                    if viewModel.filteredPins.isEmpty {
                        emptyState
                    } else {
                        pinsGrid
                    }
                }

                addButton
            }
            .navigationBarHidden(true)
        }
        .navigationViewStyle(.stack)
        .sheet(isPresented: $showAddPin) {
            AddPinView().environmentObject(viewModel)
        }
    }

    // MARK: Header
    private var headerView: some View {
        HStack {
            VStack(alignment: .leading, spacing: 2) {
                Text("My Board")
                    .font(.system(size: horizontalSizeClass == .regular ? 34 : 28,
                                  weight: .bold, design: .serif))
                    .foregroundColor(.textDark)
                Text("\(viewModel.pins.count) pins · 🔥 \(viewModel.streakCount) day streak")
                    .font(.subheadline)
                    .foregroundColor(.textMuted)
            }
            Spacer()
            Image(systemName: "sparkle")
                .font(.title2)
                .foregroundColor(.pastelPurple)
        }
        .padding(.horizontal, horizontalSizeClass == .regular ? 32 : 20)
        .padding(.top, 60)
        .padding(.bottom, 12)
    }

    // MARK: Category chips
    private var categoryScrollView: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 10) {
                CategoryChip(title: "All", emoji: "🌟", isSelected: viewModel.selectedCategory == nil)
                    .onTapGesture { withAnimation { viewModel.selectedCategory = nil } }

                ForEach(QuotePin.Category.allCases, id: \.self) { cat in
                    CategoryChip(title: cat.rawValue, emoji: cat.emoji, isSelected: viewModel.selectedCategory == cat)
                        .onTapGesture { withAnimation { viewModel.selectedCategory = cat } }
                }
            }
            .padding(.horizontal, horizontalSizeClass == .regular ? 32 : 20)
            .padding(.vertical, 8)
        }
    }

    // MARK: Search
    private var searchBar: some View {
        HStack {
            Image(systemName: "magnifyingglass").foregroundColor(.textMuted)
            TextField("Search quotes…", text: $viewModel.searchText)
                .font(.subheadline)
        }
        .padding(10)
        .background(Color.white.opacity(0.85))
        .cornerRadius(14)
        .padding(.horizontal, horizontalSizeClass == .regular ? 32 : 20)
        .padding(.bottom, 10)
    }

    // MARK: Grid
    private var pinsGrid: some View {
        ScrollView {
            MasonryLayout(columns: columnCount, spacing: 12) {
                ForEach(viewModel.filteredPins) { pin in
                    PinCardView(pin: pin)
                        .environmentObject(viewModel)
                }
            }
            .padding(.horizontal, horizontalSizeClass == .regular ? 32 : 16)
            .padding(.bottom, 110)
        }
    }

    // MARK: Empty
    private var emptyState: some View {
        VStack(spacing: 16) {
            Spacer()
            Text("🌸").font(.system(size: 60))
            Text("Your board is empty")
                .font(.title3).fontWeight(.semibold).foregroundColor(.textDark)
            Text("Tap + to add your first quote or photo")
                .font(.subheadline).foregroundColor(.textMuted)
            Spacer()
        }
    }

    // MARK: FAB
    private var addButton: some View {
        Button { showAddPin = true } label: {
            HStack(spacing: 6) {
                Image(systemName: "plus").fontWeight(.bold)
                Text("Add Pin").fontWeight(.semibold)
            }
            .foregroundColor(.white)
            .padding(.horizontal, 22)
            .padding(.vertical, 14)
            .background(LinearGradient.pinGradient)
            .cornerRadius(30)
            .shadow(color: .pastelPink.opacity(0.45), radius: 12, x: 0, y: 6)
        }
        .padding(.trailing, horizontalSizeClass == .regular ? 40 : 20)
        .padding(.bottom, 28)
    }
}

// MARK: - Category Chip
struct CategoryChip: View {
    let title: String
    let emoji: String
    let isSelected: Bool

    var body: some View {
        HStack(spacing: 4) {
            Text(emoji).font(.caption)
            Text(title).font(.caption).fontWeight(.medium)
        }
        .padding(.horizontal, 14)
        .padding(.vertical, 7)
        .background(isSelected ? Color.pastelPink : Color.white.opacity(0.9))
        .foregroundColor(isSelected ? .white : .textDark)
        .cornerRadius(20)
        .shadow(color: .black.opacity(0.06), radius: 4, x: 0, y: 2)
        .animation(.spring(response: 0.3), value: isSelected)
    }
}
