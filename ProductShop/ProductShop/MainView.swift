//
//  MainView.swift
//  ProductShop
//
//  Created by Saida Mammadova on 27.08.26.
//

import SwiftUI

struct MainView: View {
    var body: some View {
        NavigationStack {
            ProductListView()
                .navigationDestination(for: Product.self) { product in
                    ProductDetailView(product: product)
                }
        }
    }
}

#Preview {
    MainView()
}

