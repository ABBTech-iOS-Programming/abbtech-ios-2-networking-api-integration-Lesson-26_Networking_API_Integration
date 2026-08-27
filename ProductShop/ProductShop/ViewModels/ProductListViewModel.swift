//
//  ProductListViewModel.swift
//  ProductShop
//
//  Created by Saida Mammadova on 27.08.26.
//

import SwiftUI

@Observable
class ProductListViewModel {
    
    // MARK: - Public state (View bunlara baxacaq)
    
    var categories: [CategoryItem] = []
    var selectedCategory: CategoryItem? = nil   // nil = "All"
    var loadState: LoadState = .loading
    var searchText: String = ""
    
    // MARK: - Load state enum
    
    enum LoadState {
        case loading
        case loaded([Product])
        case empty
        case error(String)
    }
    
    // MARK: - Computed: search-ə görə süzülmüş nəticə
    
    var displayedProducts: [Product] {
        guard case .loaded(let products) = loadState else {
            return []
        }
        
        if searchText.isEmpty {
            return products
        }
        
        return products.filter {
            $0.title.localizedCaseInsensitiveContains(searchText)
        }
    }
    
    // MARK: - Actions
    
    func loadCategories() async {
        do {
            categories = try await ProductAPI.fetchCategories()
        } catch {
            // kateqoriyalar yüklənməsə də, tab-lar boş qalar, app crash olmaz
            print("Kateqoriya xətası:", error)
        }
    }
    
    func selectCategory(_ category: CategoryItem?) async {
        selectedCategory = category
        await loadProducts()
    }
    
    func loadProducts() async {
        loadState = .loading
        
        do {
            let products = try await ProductAPI.fetchProducts(category: selectedCategory?.slug)
            loadState = products.isEmpty ? .empty : .loaded(products)
        } catch {
            loadState = .error(error.localizedDescription)
        }
    }
}
