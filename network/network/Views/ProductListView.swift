//
//  ProductListView.swift
//  network
//
//  Created by azer on 25.08.26.
//

import SwiftUI

struct ProductListView: View {
    let columns = [GridItem(.flexible()), GridItem(.flexible())]
    let selectedCategory: String
    @State private var vm = ProductViewModel()

    var body: some View {
        LazyVGrid(columns: columns, spacing: 5) {
            ForEach(vm.products ?? []) { product in
                NavigationLink(value: product) {
                    ProductView(product: product)
                }
                .buttonStyle(.plain)
            }
        }
        .task(id: selectedCategory) {
            await vm.getProducts(for: selectedCategory)
        }
        .navigationDestination(for: Product.self) { product in
                    ProductDetailView(product: product)
                }
    }
}

#Preview {
    NavigationStack{
        ProductListView(selectedCategory: "beauty")
    }
    
   
}
