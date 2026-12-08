import SwiftUI

struct PinCardView: View {
    @EnvironmentObject var viewModel: PinBoardViewModel
    let pin: QuotePin
    @State private var showDetail = false

    var body: some View {
        Button { showDetail = true } label: {
            cardContent
        }
        .buttonStyle(.plain)
        .sheet(isPresented: $showDetail) {
            PinDetailView(pin: pin).environmentObject(viewModel)
        }
    }

    @ViewBuilder
    private var cardContent: some View {
        ZStack(alignment: .bottomLeading) {
            // Background: photo or pastel color
            if let data = pin.imageData, let uiImage = UIImage(data: data) {
                Image(uiImage: uiImage)
                    .resizable()
                    .scaledToFill()
                    .frame(minHeight: 120)
                    .clipped()
                    .overlay(
                        LinearGradient(
                            colors: [.clear, .black.opacity(0.45)],
                            startPoint: .top,
                            endPoint: .bottom
                        )
                    )
            } else {
                Color(hex: pin.colorHex)
                    .frame(minHeight: 100)
            }

            // Quote overlay
            VStack(alignment: .leading, spacing: 4) {
                Text(pin.quote)
                    .font(.system(size: 13, weight: .medium, design: .serif))
                    .foregroundColor(pin.imageData != nil ? .white : .textDark)
                    .lineLimit(5)
                    .multilineTextAlignment(.leading)

                if !pin.author.isEmpty {
                    Text("— \(pin.author)")
                        .font(.caption2)
                        .foregroundColor(pin.imageData != nil ? .white.opacity(0.8) : .textMuted)
                }
            }
            .padding(12)

            // Favorite badge
            if pin.isFavorite {
                VStack {
                    HStack {
                        Spacer()
                        Image(systemName: "heart.fill")
                            .font(.caption)
                            .foregroundColor(.pastelPink)
                            .padding(6)
                            .background(Color.white.opacity(0.85))
                            .clipShape(Circle())
                            .padding(8)
                    }
                    Spacer()
                }
            }
        }
        .cornerRadius(16)
        .shadow(color: .black.opacity(0.08), radius: 6, x: 0, y: 3)
    }
}
