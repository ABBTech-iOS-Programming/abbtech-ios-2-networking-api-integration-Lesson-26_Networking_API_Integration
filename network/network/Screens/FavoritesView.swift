//
//  FavoritesView.swift
//  network
//
//  Created by azer on 25.08.26.
//

import SwiftUI

struct FavoritesView: View {
    @Environment(FavoriteViewModel.self) private var favoriteVM
    let columns = [GridItem(.flexible()), GridItem(.flexible())]
    
    var body: some View {
        ScrollView {
            if favoriteVM.favorites.isEmpty {
                emptyState
            } else {
                LazyVGrid(columns: columns, spacing: 5) {
                    ForEach(favoriteVM.favorites) { product in
                        NavigationLink(value: product) {
                            ProductView(product: product)
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding(.horizontal)
            }
        }
        .navigationTitle("Favorites")
        .navigationDestination(for: Product.self) { product in
            ProductDetailView(product: product)
        }
    }
    
    private var emptyState: some View {
        VStack(spacing: 12) {
            Image(systemName: "heart")
                .font(.system(size: 40))
                .foregroundStyle(.secondary)
            Text("Hələ favorit məhsul yoxdur")
                .font(.system(size: 15))
                .foregroundStyle(.secondary)
        }
        .padding(.top, 100)
    }
}

#Preview {
    NavigationStack {
        FavoritesView()
    }
    .environment(FavoriteViewModel())
}
