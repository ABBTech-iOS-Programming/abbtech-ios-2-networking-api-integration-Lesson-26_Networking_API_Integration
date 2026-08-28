//
//  Product.swift
//  ProductShop
//
//  Created by Saida Mammadova on 27.08.26.
//

import Foundation

struct Product: Identifiable, Hashable, Decodable {
    let id: Int
    let title: String
    let description: String
    let category: String
    let price: Double
    let discountPercentage: Double
    let rating: Double
    let stock: Int
    let brand: String?
    let thumbnail: String
    let images: [String]
}

struct ProductListResponse: Decodable {
    let products: [Product]
    let total: Int
    let skip: Int
    let limit: Int
}

extension Product {
    var discountedPrice: Double {
        price * (1 - discountPercentage / 100)
    }
    
    var hasDiscount: Bool {
        discountPercentage > 0
    }
}
