import SwiftUI

struct ProductDetailsScreen: View {
    @State private var selectedIndex = 0

    private let categories = [
        "Beauty",
        "Essence",
        "Makeup"
    ]

    private let images = [
        "https://cdn.dummyjson.com/product-images/beauty/essence-mascara-lash-princess/1.webp",
        "https://cdn.dummyjson.com/product-images/beauty/eyeshadow-palette-with-mirror/1.webp",
        "https://cdn.dummyjson.com/product-images/beauty/powder-canister/1.webp",
        "https://cdn.dummyjson.com/product-images/beauty/red-lipstick/1.webp"
    ]

    var body: some View {
        NavigationStack {
            ScrollView(.vertical, showsIndicators: false) {
                VStack(alignment: .leading, spacing: 20) {

                    ProductGalleryView(
                        images: images,
                        selectedIndex: $selectedIndex
                    )

                    VStack(alignment: .leading, spacing: 10) {
                        ProductInfoView(
                            title: "Essence Mascara Lash Princess",
                            categories: categories
                        )

                        ProductRatingStockView(
                            rating: 4.9,
                            reviewCount: 3,
                            stockCount: 5
                        )

                        Divider()

                        ProductDescriptionView(
                            description:
                                "A popular mascara known for volumizing and lengthening effects. Long-lasting and cruelty-free."
                        )
                    }
                    .padding(.bottom, 10)

                    QuontityStepper()

                    ProductBottomBar(
                        price: 9.99
                    ) {
                        print("add cart")
                    }
                }
                .padding(24)
                .padding(.bottom, 40)
            }
            .navigationTitle("Product Detail").navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        print("favorite")
                    } label: {
                        Image(systemName: "heart")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 26, height: 26)
                    }
                }.sharedBackgroundVisibility(.hidden)
            }
        }
    }
}

#Preview {
    ProductDetailsScreen()
}
