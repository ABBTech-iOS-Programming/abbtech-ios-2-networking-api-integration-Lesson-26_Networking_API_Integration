import SwiftUI

struct ProductDetailView: View {

    let product: Product

    @Environment(FavoritesManager.self) private var favoritesManager
    @State private var quantity = 1
    @State private var showComingSoon = false

    private var totalPrice: Double {
        product.discountedPrice * Double(quantity)
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                imageSection
                titleSection
                ratingAndStockSection
                Divider()
                descriptionSection
                quantitySection
                actionButtons
            }
            .padding()
        }
        .navigationBarTitleDisplayMode(.inline)
        .comingSoonAlert(isPresented: $showComingSoon)
        .toolbar {
            ToolbarItem(placement: .principal) {
                Text("Product Detail")
                    .font(.headline)
            }
            ToolbarItem(placement: .topBarTrailing) {
                Button {
                    favoritesManager.toggle(product)
                } label: {
                    Image(systemName: favoritesManager.isFavorite(product) ? "heart.fill" : "heart")
                        .foregroundStyle(favoritesManager.isFavorite(product) ? .red : .primary)
                }
            }
        }
    }

    // MARK: - Sections

    private var imageSection: some View {
        ImageCarouselView(
            imageURLs: product.images.isEmpty
                ? [product.thumbnail] : product.images
        )
        .frame(maxWidth: .infinity)
    }

    private var titleSection: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(product.title)
                .font(.title2)
                .fontWeight(.bold)

            Text(
                "\(product.category.capitalized) • \(product.brand ?? "Generic")"
            )
            .font(.subheadline)
            .foregroundStyle(.secondary)
        }
    }

    private var ratingAndStockSection: some View {
        HStack {
            HStack(spacing: 4) {
                Image(systemName: "star.fill")
                Text(String(format: "%.1f", product.rating))
                    .fontWeight(.semibold)
            }
            .foregroundStyle(.yellow)

            Spacer()

            Text("In stock: \(product.stock)")
                .font(.caption)
                .fontWeight(.semibold)
                .foregroundStyle(.green)
                .padding(.horizontal, 10)
                .padding(.vertical, 5)
                .background(Color.green.opacity(0.15))
                .clipShape(Capsule())
        }
    }

    private var descriptionSection: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text("Description")
                .font(.headline)

            Text(product.description)
                .font(.subheadline)
                .foregroundStyle(.secondary)
        }
    }

    private var quantitySection: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("Quantity")
                .font(.headline)

            QuantityStepperView(quantity: $quantity, minimum: 1)
        }
    }

    private var actionButtons: some View {
        HStack {
            VStack(alignment: .leading, spacing: 2) {
                Text("Price")
                    .font(.caption)
                    .foregroundStyle(.secondary)
                Text("$\(totalPrice, specifier: "%.2f")")
                    .font(.title3)
                    .fontWeight(.bold)
                    .foregroundStyle(.appOrange)
            }

            Spacer()

            Button {
                showComingSoon = true
            } label: {
                Text("Add to Cart")
                    .font(.headline)
                    .foregroundStyle(.white)
                    .padding(.horizontal, 32)
                    .padding(.vertical, 14)
                    .background(Color.appOrange)
                    .clipShape(RoundedRectangle(cornerRadius: 14))
            }
        }
        .padding(.top, 8)
    }
}

#Preview {
    NavigationStack {
        ProductDetailView(
            product: Product(
                id: 1,
                title: "Essence Mascara Lash Princess",
                description:
                    "A popular mascara known for volumizing and lengthening effects. Long-lasting and cruelty-free.",
                category: "beauty",
                price: 9.99,
                discountPercentage: 7.17,
                rating: 4.9,
                stock: 5,
                brand: "Essence",
                thumbnail:
                    "https://cdn.dummyjson.com/product-images/beauty/essence-mascara-lash-princess/thumbnail.webp",
                images: []
            )
        )
        .environment(FavoritesManager())
    }
}
