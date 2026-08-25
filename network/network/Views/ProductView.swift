//
//  ProductView.swift
//  network
//
//  Created by azer on 25.08.26.
//

import SwiftUI
import SDWebImageSwiftUI

struct ProductView: View {
    let product: Product
    @Environment(FavoriteViewModel.self) private var favoriteVM
    
    private var formattedPrice: String {
        String(format: "$%.2f", product.price)
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            WebImage(url: URL(string: product.thumbnail)) { image in
                image
                    .resizable()
                    .scaledToFit()
            } placeholder: {
                ProgressView()
            }
            .indicator(.activity)
            .transition(.fade(duration: 0.2))
            .frame(maxWidth: .infinity)
            .frame(height: 108)
            .background(Color(.systemGray6))
            .clipShape(RoundedRectangle(cornerRadius: 14))
            
            Text(product.title)
                .font(.system(size: 13))
                .fontWeight(.semibold)
                .lineLimit(1)
            
            Text(product.description)
                .font(.system(size: 10))
                .foregroundStyle(.secondary)
                .lineLimit(2)
            
            HStack {
                Text(product.formattedDiscountedPrice)
                    .font(.system(size: 14))
                    .fontWeight(.semibold)
                Spacer()
                if product.hasDiscount {
                        Text(product.formattedPrice)
                            .font(.system(size: 10))
                            .foregroundStyle(.secondary)
                            .strikethrough()
                    }
                Button {
                    // add to cart
                } label: {
                    Image(systemName: "plus")
                        .foregroundColor(.white)
                }
                .frame(width: 30, height: 30)
                .background(.main)
                .clipShape(RoundedRectangle(cornerRadius: 10))
            }
        }
        .padding(6)
        .frame(height: 212)
        .background(.white)
        .clipShape(RoundedRectangle(cornerRadius: 18))
        .overlay(alignment: .topLeading) {
            HStack(spacing: 2) {
                Image(systemName: "star.fill")
                    .font(.system(size: 8))
                    .foregroundColor(.yellow)
                Text(String(format: "%.1f", product.rating))
                    .foregroundColor(.yellow)
                    .font(.system(size: 10))
                    .fontWeight(.semibold)
            }
            .padding(14)
        }
        .overlay(alignment: .topTrailing) {
                    Button {
                        favoriteVM.toggle(product)
                    } label: {
                        Image(systemName: favoriteVM.isFavorite(product) ? "heart.fill" : "heart")
                            .font(.system(size: 12))
                            .foregroundColor(favoriteVM.isFavorite(product) ? .red : .secondary)
                            .padding(8)
                            .background(.white.opacity(0.9))
                            .clipShape(Circle())
                    }
                    .buttonStyle(.plain)
                    .padding(6)
                }
    }
}

#Preview {
    ProductView(
        product: Product(
            id: 1,
            title: "Essence Mascara Lash Princess",
            description: "The Essence Mascara Lash Princess is a popular mascara known for its volumizing and lengthening effects. Achieve dramatic lashes with this long-lasting and cruelty-free formula.",
            category: "beauty",
            price: 9.99,
            discountPercentage: 10.48,
            rating: 2.56,
            stock: 99,
            tags: ["beauty", "mascara"],
            brand: "Essence",
            sku: "BEA-ESS-ESS-001",
            weight: 4,
            dimensions: Dimensions(width: 15.14, height: 13.08, depth: 22.99),
            warrantyInformation: "1 week warranty",
            shippingInformation: "Ships in 3-5 business days",
            availabilityStatus: "In Stock",
            reviews: [
                Review(rating: 3, comment: "Would not recommend!", date: "2025-04-30T09:41:02.053Z", reviewerName: "Eleanor Collins", reviewerEmail: "eleanor.collins@x.dummyjson.com"),
                Review(rating: 4, comment: "Very satisfied!", date: "2025-04-30T09:41:02.053Z", reviewerName: "Lucas Gordon", reviewerEmail: "lucas.gordon@x.dummyjson.com"),
                Review(rating: 5, comment: "Highly impressed!", date: "2025-04-30T09:41:02.053Z", reviewerName: "Eleanor Collins", reviewerEmail: "eleanor.collins@x.dummyjson.com")
            ],
            returnPolicy: "No return policy",
            minimumOrderQuantity: 48,
            meta: Meta(
                createdAt: "2025-04-30T09:41:02.053Z",
                updatedAt: "2025-04-30T09:41:02.053Z",
                barcode: "5784719087687",
                qrCode: "https://cdn.dummyjson.com/public/qr-code.png"
            ),
            images: ["https://cdn.dummyjson.com/product-images/beauty/essence-mascara-lash-princess/1.webp"],
            thumbnail: "https://cdn.dummyjson.com/product-images/beauty/essence-mascara-lash-princess/thumbnail.webp"
        )
    )
    .frame(width: 170)
    .padding()
}
