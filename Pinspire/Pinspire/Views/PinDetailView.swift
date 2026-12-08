import SwiftUI

struct PinDetailView: View {
    @EnvironmentObject var viewModel: PinBoardViewModel
    @Environment(\.dismiss) var dismiss
    let pin: QuotePin

    var body: some View {
        NavigationView {
            ZStack {
                Color.backgroundCream.ignoresSafeArea()

                ScrollView {
                    VStack(spacing: 24) {
                        // Image or color block
                        if let data = pin.imageData, let uiImage = UIImage(data: data) {
                            Image(uiImage: uiImage)
                                .resizable()
                                .scaledToFit()
                                .cornerRadius(20)
                                .shadow(color: .black.opacity(0.1), radius: 10, x: 0, y: 5)
                        } else {
                            RoundedRectangle(cornerRadius: 20)
                                .fill(Color(hex: pin.colorHex))
                                .frame(height: 200)
                                .overlay(
                                    Text(pin.category.emoji)
                                        .font(.system(size: 60))
                                )
                        }

                        // Quote
                        VStack(spacing: 10) {
                            Text("\"\(pin.quote)\"")
                                .font(.system(size: 22, weight: .medium, design: .serif))
                                .foregroundColor(.textDark)
                                .multilineTextAlignment(.center)
                                .padding(.horizontal)

                            if !pin.author.isEmpty {
                                Text("— \(pin.author)")
                                    .font(.subheadline)
                                    .foregroundColor(.textMuted)
                            }
                        }

                        // Category tag
                        HStack {
                            Text(pin.category.emoji + " " + pin.category.rawValue)
                                .font(.caption)
                                .fontWeight(.semibold)
                                .padding(.horizontal, 14)
                                .padding(.vertical, 6)
                                .background(Color.pastelPurple.opacity(0.25))
                                .cornerRadius(12)
                        }

                        // Date
                        Text("Added \(pin.dateAdded.formatted(date: .abbreviated, time: .omitted))")
                            .font(.caption)
                            .foregroundColor(.textMuted)

                        Spacer(minLength: 40)
                    }
                    .padding(24)
                }
            }
            .navigationTitle("Pin")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Close") { dismiss() }
                        .foregroundColor(.pastelPink)
                }
                ToolbarItem(placement: .navigationBarTrailing) {
                    HStack(spacing: 16) {
                        // Favorite toggle
                        Button {
                            viewModel.toggleFavorite(pin)
                        } label: {
                            Image(systemName: pin.isFavorite ? "heart.fill" : "heart")
                                .foregroundColor(.pastelPink)
                        }

                        // Delete
                        Button {
                            viewModel.deletePin(pin)
                            dismiss()
                        } label: {
                            Image(systemName: "trash")
                                .foregroundColor(.textMuted)
                        }
                    }
                }
            }
        }
    }
}
