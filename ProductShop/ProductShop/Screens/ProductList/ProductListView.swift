//
//  ProductList.swift
//  ProductShop
//
//  Created by Saida Mammadova on 27.08.26.
//

import SwiftUI

struct ProductListView: View {

    @State private var viewModel = ProductListViewModel()

    private let columns = [
        GridItem(.flexible(), spacing: 16),
        GridItem(.flexible(), spacing: 16),
    ]

    var body: some View {
        VStack(spacing: 10) {
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    headerSection
                        .padding()
                    categorySection
                    contentSection
                }
            }
            .refreshable {
                await viewModel.loadProducts()
            }

            ProductTabBarView()
        }
        .background(Color(.categoryBG).opacity(0.6))
        .task {
            await viewModel.loadCategories()
            await viewModel.loadProducts()
        }

    }

    // MARK: - Sections

    private var headerSection: some View {
        ProductListHeaderView(searchText: $viewModel.searchText)
    }

    private var categorySection: some View {
        CategoryTabsView(
            categories: viewModel.categories,
            selectedCategory: viewModel.selectedCategory,
            onSelect: { category in
                Task { await viewModel.selectCategory(category) }
            }
        )
    }

    @ViewBuilder
    private var contentSection: some View {
        switch viewModel.loadState {
        case .loading:
            LoadingView()
        case .empty:
            EmptyStateView(message: "Məhsul tapılmadı")
        case .error(let message):
            ErrorStateView(message: message) {
                Task { await viewModel.loadProducts() }
            }
        case .loaded:
            productGrid
        }
    }

    private var productGrid: some View {
        LazyVGrid(columns: columns, spacing: 20) {
            ForEach(viewModel.displayedProducts) { product in
                NavigationLink(value: product) {
                    ProductCardView(product: product)
                }
                .buttonStyle(.plain)
            }
        }
        .padding(.horizontal)
    }
}

#Preview {
    NavigationStack {
        ProductListView()
    }
}
