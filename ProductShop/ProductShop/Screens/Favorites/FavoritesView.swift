//
//  FavoritesView.swift
//  ProductShop
//
//  Created by Saida Mammadova on 28.08.26.
//

import SwiftUI

struct FavoritesView: View {

    @Environment(FavoritesManager.self) private var favoritesManager

    @State private var loadState: LoadState = .loading

    enum LoadState {
        case loading
        case loaded([Product])
        case empty
        case error(String)
    }

    private let columns = [
        GridItem(.flexible(), spacing: 16),
        GridItem(.flexible(), spacing: 16),
    ]

    var body: some View {
        ScrollView {
            contentSection
        }
        .background(Color(.categoryBG).opacity(0.6))
        .navigationTitle("Favorites")
        .navigationBarTitleDisplayMode(.inline)
        .task(id: favoritesManager.favoriteIDs) {
            await loadFavorites()
        }
    }

    // MARK: - Sections

    @ViewBuilder
    private var contentSection: some View {
        switch loadState {
        case .loading:
            LoadingView()
        case .empty:
            EmptyStateView(message: "Sevimli məhsul yoxdur")
                .padding(.top, 60)
        case .error(let message):
            ErrorStateView(message: message) {
                Task { await loadFavorites() }
            }
        case .loaded(let products):
            productGrid(products)
        }
    }

    private func productGrid(_ products: [Product]) -> some View {
        LazyVGrid(columns: columns, spacing: 24) {
            ForEach(products) { product in
                NavigationLink(value: product) {
                    ProductCardView(product: product)
                }
                .buttonStyle(.plain)
            }
        }
        .padding(.horizontal)
        .padding(.top, 16)
    }

    // MARK: - Actions

    private func loadFavorites() async {
        let ids = favoritesManager.favoriteIDs

        guard !ids.isEmpty else {
            loadState = .empty
            return
        }

        loadState = .loading
        do {
            let products = try await ProductAPI.fetchProducts(ids: ids)
            loadState = products.isEmpty ? .empty : .loaded(products)
        } catch {
            loadState = .error(error.localizedDescription)
        }
    }
}

#Preview {
    NavigationStack {
        FavoritesView()
            .environment(FavoritesManager())
    }
}
