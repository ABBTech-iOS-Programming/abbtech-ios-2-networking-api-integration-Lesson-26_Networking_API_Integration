//
//  FavoriteViewModel.swift
//  network
//
//  Created by azer on 25.08.26.
//

import SwiftUI

@Observable
final class FavoriteViewModel {
    private(set) var favorites: [Product] = []
    
    func isFavorite(_ product: Product) -> Bool {
        favorites.contains(product)
    }
    
    func toggle(_ product: Product) {
        if let index = favorites.firstIndex(of: product) {
            favorites.remove(at: index)
        } else {
            favorites.append(product)
        }
    }
}
