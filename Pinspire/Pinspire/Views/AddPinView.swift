import SwiftUI
import PhotosUI

struct AddPinView: View {
    @EnvironmentObject var viewModel: PinBoardViewModel
    @Environment(\.dismiss) var dismiss

    @State private var quote: String = ""
    @State private var author: String = ""
    @State private var selectedCategory: QuotePin.Category = .inspiration
    @State private var selectedColor: String = PastelPalette.randomHex()
    @State private var selectedItem: PhotosPickerItem? = nil
    @State private var selectedImageData: Data? = nil
    @State private var showingColorPicker = false

    var body: some View {
        NavigationView {
            ZStack {
                Color.backgroundCream.ignoresSafeArea()

                ScrollView {
                    VStack(spacing: 22) {

                        // Photo picker
                        photoPicker

                        // Quote input
                        VStack(alignment: .leading, spacing: 6) {
                            label("Quote or Caption")
                            TextEditor(text: $quote)
                                .frame(minHeight: 100)
                                .padding(10)
                                .background(Color.white)
                                .cornerRadius(14)
                                .overlay(RoundedRectangle(cornerRadius: 14).stroke(Color.pastelPurple.opacity(0.3)))
                                .font(.system(size: 15, design: .serif))
                        }

                        // Author
                        VStack(alignment: .leading, spacing: 6) {
                            label("Author (optional)")
                            TextField("e.g. Marie Curie", text: $author)
                                .textFieldStyle(.plain)
                                .padding(12)
                                .background(Color.white)
                                .cornerRadius(14)
                                .overlay(RoundedRectangle(cornerRadius: 14).stroke(Color.pastelPurple.opacity(0.3)))
                        }

                        // Category
                        VStack(alignment: .leading, spacing: 10) {
                            label("Category")
                            ScrollView(.horizontal, showsIndicators: false) {
                                HStack(spacing: 10) {
                                    ForEach(QuotePin.Category.allCases, id: \.self) { cat in
                                        CategoryChip(
                                            title: cat.rawValue,
                                            emoji: cat.emoji,
                                            isSelected: selectedCategory == cat
                                        )
                                        .onTapGesture { selectedCategory = cat }
                                    }
                                }
                            }
                        }

                        // Background color (shown when no image)
                        if selectedImageData == nil {
                            VStack(alignment: .leading, spacing: 10) {
                                label("Card Color")
                                colorGrid
                            }
                        }

                        // Preview
                        VStack(alignment: .leading, spacing: 6) {
                            label("Preview")
                            previewCard
                        }

                        Spacer(minLength: 30)
                    }
                    .padding(20)
                }
            }
            .navigationTitle("New Pin")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel") { dismiss() }.foregroundColor(.textMuted)
                }
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Save") { savePin() }
                        .fontWeight(.semibold)
                        .foregroundColor(quote.trimmingCharacters(in: .whitespaces).isEmpty ? .textMuted : .pastelPink)
                        .disabled(quote.trimmingCharacters(in: .whitespaces).isEmpty)
                }
            }
        }
    }

    // MARK: - Photo Picker
    private var photoPicker: some View {
        PhotosPicker(selection: $selectedItem, matching: .images) {
            ZStack {
                if let data = selectedImageData, let uiImage = UIImage(data: data) {
                    Image(uiImage: uiImage)
                        .resizable()
                        .scaledToFill()
                        .frame(height: 180)
                        .clipped()
                        .cornerRadius(18)
                        .overlay(
                            VStack {
                                Spacer()
                                HStack {
                                    Spacer()
                                    Label("Change", systemImage: "photo")
                                        .font(.caption)
                                        .foregroundColor(.white)
                                        .padding(8)
                                        .background(Color.black.opacity(0.4))
                                        .cornerRadius(10)
                                        .padding(10)
                                }
                            }
                        )
                } else {
                    RoundedRectangle(cornerRadius: 18)
                        .fill(Color.pastelBlue.opacity(0.3))
                        .frame(height: 140)
                        .overlay(
                            VStack(spacing: 8) {
                                Image(systemName: "photo.on.rectangle.angled")
                                    .font(.system(size: 32))
                                    .foregroundColor(.pastelPurple)
                                Text("Add photo from Photos")
                                    .font(.subheadline)
                                    .foregroundColor(.textMuted)
                                Text("Works great with Pinterest screenshots!")
                                    .font(.caption)
                                    .foregroundColor(.textMuted.opacity(0.8))
                            }
                        )
                }
            }
        }
        .onChange(of: selectedItem) { newItem in
            Task {
                if let data = try? await newItem?.loadTransferable(type: Data.self) {
                    selectedImageData = data
                }
            }
        }
    }

    // MARK: - Color grid
    private var colorGrid: some View {
        LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 6), spacing: 10) {
            ForEach(PastelPalette.hexValues, id: \.self) { hex in
                Circle()
                    .fill(Color(hex: hex))
                    .frame(width: 38, height: 38)
                    .overlay(
                        Circle().stroke(Color.textDark.opacity(selectedColor == hex ? 0.5 : 0), lineWidth: 2)
                    )
                    .onTapGesture { selectedColor = hex }
            }
        }
    }

    // MARK: - Preview card
    private var previewCard: some View {
        ZStack(alignment: .bottomLeading) {
            if let data = selectedImageData, let uiImage = UIImage(data: data) {
                Image(uiImage: uiImage)
                    .resizable()
                    .scaledToFill()
                    .frame(height: 160)
                    .clipped()
                    .overlay(LinearGradient(colors: [.clear, .black.opacity(0.4)], startPoint: .top, endPoint: .bottom))
            } else {
                Color(hex: selectedColor).frame(height: 120)
            }

            VStack(alignment: .leading, spacing: 4) {
                Text(quote.isEmpty ? "Your quote will appear here…" : quote)
                    .font(.system(size: 13, weight: .medium, design: .serif))
                    .foregroundColor(selectedImageData != nil ? .white : .textDark)
                    .lineLimit(4)
                if !author.isEmpty {
                    Text("— \(author)")
                        .font(.caption2)
                        .foregroundColor(selectedImageData != nil ? .white.opacity(0.8) : .textMuted)
                }
            }
            .padding(12)
        }
        .cornerRadius(16)
        .shadow(color: .black.opacity(0.08), radius: 6, x: 0, y: 3)
    }

    // MARK: - Helpers
    private func label(_ text: String) -> some View {
        Text(text)
            .font(.caption)
            .fontWeight(.semibold)
            .foregroundColor(.textMuted)
            .textCase(.uppercase)
            .tracking(0.5)
    }

    private func savePin() {
        let newPin = QuotePin(
            imageData: selectedImageData,
            quote: quote.trimmingCharacters(in: .whitespaces),
            author: author.trimmingCharacters(in: .whitespaces),
            category: selectedCategory,
            colorHex: selectedColor
        )
        viewModel.addPin(newPin)
        dismiss()
    }
}
