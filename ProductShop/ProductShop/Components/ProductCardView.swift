//
//  ProductCardView.swift
//  ProductShop
//
//  Created by Saida Mammadova on 27.08.26.
//

import SwiftUI

struct ProductCardView: View {
    let product: Product

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            ZStack(alignment: .topLeading) {
                AsyncImage(url: URL(string: product.thumbnail)) { phase in
                    switch phase {
                    case .success(let image):
                        image
                            .resizable()
                            .scaledToFit()
                            .padding(20)
                    case .failure:
                        placeholderImage
                    case .empty:
                        placeholderImage
                            .overlay(ProgressView())
                    @unknown default:
                        placeholderImage
                    }
                }
                .frame(height: 130)
                .frame(maxWidth: .infinity)
                .background(Color.appOrange.opacity(0.15))
                .clipShape(RoundedRectangle(cornerRadius: 16))

                ratingBadge
                    .padding(8)
            }

            Text(product.title)
                .font(.subheadline)
                .fontWeight(.semibold)
                .lineLimit(1)

            Text(product.brand ?? product.category)
                .font(.caption)
                .foregroundStyle(.secondary)

            HStack {
                priceView

                Spacer()

                Button {
                    // sebete elave etme — irelide
                } label: {
                    Image(systemName: "plus")
                        .font(.subheadline)
                        .foregroundStyle(.white)
                        .frame(width: 28, height: 28)
                        .background(Color.appOrange)
                        .clipShape(RoundedRectangle(cornerRadius: 8))
                }
            }
        }
        .padding(8)
        .background(Color(.white))
        .clipShape(RoundedRectangle(cornerRadius: 16))
    }

    private var placeholderImage: some View {
        Rectangle()
            .fill(Color(.systemGray5))
            .overlay(
                Image(systemName: "photo")
                    .font(.title2)
                    .foregroundStyle(.secondary)
            )
    }

    private var ratingBadge: some View {
        HStack(spacing: 4) {
            Image(systemName: "star.fill")
            Text(String(format: "%.1f", product.rating))
                .fontWeight(.semibold)
        }
        .foregroundStyle(.orange)
        .font(.caption2)
        .padding(.horizontal, 6)
        .padding(.vertical, 3)
    }
    
    @ViewBuilder
    private var priceView: some View {
        if product.hasDiscount {
            VStack(alignment: .leading, spacing: 2) {
                Text("$\(product.price, specifier: "%.2f")")
                    .font(.caption2)
                    .strikethrough()
                    .foregroundStyle(.secondary)

                Text("$\(product.discountedPrice, specifier: "%.2f")")
                    .font(.headline)
                    .fontWeight(.bold)
                    .foregroundStyle(.red)
            }
        } else {
            Text("$\(product.price, specifier: "%.2f")")
                .font(.headline)
                .fontWeight(.bold)
        }
    }
}
