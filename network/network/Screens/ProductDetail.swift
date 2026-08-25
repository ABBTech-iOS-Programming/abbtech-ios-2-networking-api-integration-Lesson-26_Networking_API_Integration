//
//  ProductDetailView.swift
//  network
//
//  Created by azer on 25.08.26.
//

import SwiftUI
import SDWebImageSwiftUI

struct ProductDetailView: View {
    let product: Product
    
    @Environment(\.dismiss) private var dismiss
    @State private var quantity = 1
    @Environment(FavoriteViewModel.self) private var favoriteVM
    @State private var selectedImageIndex = 0
    
    private var formattedPrice: String {
        String(format: "$%.2f", product.price * Double(quantity))
    }
    
    
    
    private var imageCarousel: some View {
        VStack(spacing: 10) {
            TabView(selection: $selectedImageIndex) {
                ForEach(Array(product.images.enumerated()), id: \.offset) { index, imageUrl in
                    WebImage(url: URL(string: imageUrl)) { image in
                        image
                            .resizable()
                            .scaledToFit()
                            .padding(30)
                    } placeholder: {
                        ProgressView()
                    }
                    .tag(index)
                }
            }
            .tabViewStyle(.page(indexDisplayMode: .never))
            .frame(height: 320)
            .background(.carouselBg)
            .clipShape(RoundedRectangle(cornerRadius: 24))
            
            if product.images.count > 1 {
                HStack(spacing: 6) {
                    ForEach(product.images.indices, id: \.self) { index in
                        Capsule()
                            .fill(index == selectedImageIndex ? Color.main : Color.gray.opacity(0.3))
                            .frame(width: index == selectedImageIndex ? 20 : 6, height: 6)
                            .animation(.easeInOut, value: selectedImageIndex)
                    }
                }
            }
        }
    }
    
   
    private var titleSection: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(product.title)
                .font(.system(size: 22, weight: .bold))
            
            Text("\(product.category.capitalized) • \(product.brand ?? "")")
                .font(.system(size: 14))
                .foregroundStyle(.secondary)
            
            HStack {
                HStack(spacing: 4) {
                    Image(systemName: "star.fill")
                        .foregroundColor(.yellow)
                    Text(String(format: "%.1f", product.rating))
                        .fontWeight(.semibold)
                    Text("(\(product.reviews.count) reviews)")
                        .foregroundStyle(.secondary)
                }
                .font(.system(size: 14))
                
                Spacer()
                
                Text("In stock: \(product.stock)")
                    .font(.system(size: 12, weight: .semibold))
                    .foregroundColor(.green)
                    .padding(.horizontal, 12)
                    .padding(.vertical, 6)
                    .background(.badgeBg)
                    .clipShape(Capsule())
            }
            .padding(.top, 4)
        }
    }
    
    
    private var descriptionSection: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Description")
                .font(.system(size: 16, weight: .semibold))
            Text(product.description)
                .font(.system(size: 14))
                .foregroundStyle(.secondary)
                .lineSpacing(4)
        }
    }
    
   
    private var quantitySection: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("Quantity")
                .font(.system(size: 16, weight: .semibold))
            
            HStack(spacing: 16) {
                stepperButton(systemName: "minus") {
                    if quantity > 1 { quantity -= 1 }
                }
                
                Text("\(quantity)")
                    .font(.system(size: 16, weight: .semibold))
                    .frame(minWidth: 20)
                
                stepperButton(systemName: "plus") {
                    if quantity < product.stock { quantity += 1 }
                }
            }
        }
    }
    
    private func stepperButton(systemName: String, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Image(systemName: systemName)
                .font(.system(size: 14, weight: .semibold))
                .foregroundColor(.black)
                .frame(width: 40, height: 40)
                .background(Color(.systemGray5))
                .clipShape(RoundedRectangle(cornerRadius: 12))
        }
    }
    
    
    private var bottomBar: some View {
        HStack {
            VStack(alignment: .leading, spacing: 2) {
                Text("Price")
                    .font(.system(size: 12))
                    .foregroundStyle(.secondary)
                
                HStack(spacing: 6) {
                        Text(product.formattedDiscountedPrice)
                            .font(.system(size: 22, weight: .bold))
                            .foregroundColor(.main)
                        if product.hasDiscount {
                            Text(product.formattedPrice)
                                .font(.system(size: 13))
                                .foregroundStyle(.secondary)
                                .strikethrough()
                        }
                    }

            }
            
            
            Spacer()
            
            Button {
                // add to cart
            } label: {
                Text("Add to Cart")
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundColor(.white)
                    .frame(width: 200, height: 52)
            }
            .background(Color.main)
            .clipShape(RoundedRectangle(cornerRadius: 26))
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 14)
        .background(
            Color(.systemGray6)
                .ignoresSafeArea(edges: .bottom)
        )
    }
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                imageCarousel
                titleSection
                Divider()
                descriptionSection
                quantitySection
                bottomBar

            }
            .padding(.horizontal, 20)
            .padding(.top, 12)
        }
        .background(Color(.systemGray6).ignoresSafeArea())
        .navigationBarBackButtonHidden(true)
        .toolbar {
            ToolbarItem(placement: .navigationBarLeading) {
                Button { dismiss() } label: {
                    Image(systemName: "chevron.left")
                        .foregroundColor(.black)
                }
            }
            ToolbarItem(placement: .principal) {
                Text("Product Detail")
                    .font(.system(size: 17, weight: .semibold))
            }
            ToolbarItem(placement: .navigationBarTrailing) {
                Button {
                    favoriteVM.toggle(product)
                } label: {
                    Image(systemName: favoriteVM.isFavorite(product) ? "heart.fill" : "heart")
                        .foregroundColor(favoriteVM.isFavorite(product) ? .red : .black)
                }
            }
        }

    }
    
   
    
   
}

#Preview {
    NavigationStack {
        ProductDetailView(
            product: Product(
                id: 1,
                title: "Essence Mascara Lash Princess",
                description: "The Essence Mascara Lash Princess is a popular mascara known for its volumizing and lengthening effects. Achieve dramatic lashes with this long-lasting and cruelty-free formula.",
                category: "beauty",
                price: 9.99,
                discountPercentage: 10.48,
                rating: 4.9,
                stock: 5,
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
                meta: Meta(createdAt: "", updatedAt: "", barcode: "5784719087687", qrCode: ""),
                images: [
                    "https://cdn.dummyjson.com/product-images/beauty/essence-mascara-lash-princess/1.webp",
                    "https://cdn.dummyjson.com/product-images/beauty/essence-mascara-lash-princess/1.webp",
                    "https://cdn.dummyjson.com/product-images/beauty/essence-mascara-lash-princess/1.webp"
                ],
                thumbnail: "https://cdn.dummyjson.com/product-images/beauty/essence-mascara-lash-princess/thumbnail.webp"
            )
        )
    }
}
