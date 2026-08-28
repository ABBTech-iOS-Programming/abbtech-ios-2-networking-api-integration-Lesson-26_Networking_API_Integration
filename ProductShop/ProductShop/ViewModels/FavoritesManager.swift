//
//  FavoritesManager.swift
//  ProductShop
//
//  Created by Saida Mammadova on 28.08.26.
//

import SwiftUI

@Observable
class FavoritesManager {
    // Yalnız id saxlanır; məhsul məlumatı API-dən id ilə təzədən çəkilir
    private(set) var favoriteIDs: [Int] = []

    func isFavorite(_ product: Product) -> Bool {
        favoriteIDs.contains(product.id)
    }

    func toggle(_ product: Product) {
        if let index = favoriteIDs.firstIndex(of: product.id) {
            favoriteIDs.remove(at: index)
        } else {
            favoriteIDs.append(product.id)
        }
    }
}
