//
//  ImageCarouselView.swift
//  ProductShop
//
//  Created by Saida Mammadova on 27.08.26.
//

import SwiftUI

struct ImageCarouselView: View {
    
    let imageURLs: [String]
    
    @State private var currentIndex = 0

    var body: some View {
        VStack(spacing: 12) {
            TabView(selection: $currentIndex) {
                ForEach(Array(imageURLs.enumerated()), id: \.offset) { index, urlString in
                    AsyncImage(url: URL(string: urlString)) { phase in
                        switch phase {
                        case .success(let image):
                            image
                                .resizable()
                                .scaledToFit()
                        case .failure, .empty:
                            placeholderImage
                        @unknown default:
                            placeholderImage
                        }
                    }
                    .tag(index)
                }
            }
            .tabViewStyle(.page(indexDisplayMode: .never))
            .frame(maxWidth: .infinity)
            .frame(height: 280)
            .background(Color.appOrange.opacity(0.15))
            .clipShape(RoundedRectangle(cornerRadius: 16))
            
            if imageURLs.count > 1 {
                pageIndicator
            }
        }
    }
    
    private var placeholderImage: some View {
        Rectangle()
            .fill(Color(.systemGray5))
            .overlay(
                Image(systemName: "photo")
                    .font(.system(size: 40))
                    .foregroundStyle(.secondary)
            )
    }
    
    private var pageIndicator: some View {
        HStack(spacing: 6) {
            ForEach(0..<imageURLs.count, id: \.self) { index in
                Capsule()
                    .fill(index == currentIndex ? Color.appOrange : Color(.systemGray4))
                    .frame(width: index == currentIndex ? 20 : 6, height: 6)
            }
        }
    }
}

#Preview {
    ImageCarouselView(imageURLs: [
        "https://cdn.dummyjson.com/product-images/beauty/essence-mascara-lash-princess/1.webp",
        "https://cdn.dummyjson.com/product-images/beauty/essence-mascara-lash-princess/2.webp",
        "https://cdn.dummyjson.com/product-images/beauty/essence-mascara-lash-princess/3.webp"
    ])
}
