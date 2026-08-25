//
//  Product.swift
//  network
//
//  Created by azer on 21.08.26.
//


import SwiftUI



// MARK: - Welcome
struct ProductResponse:Codable {
    let products: [Product]
    let total: Int
    let skip: Int
    let limit: Int
}

// MARK: - Product
struct Product:Codable,Identifiable,Hashable {
    let id: Int
    let title: String
    let description: String
    let category: String
    let price: Double
    let discountPercentage: Double
    let rating: Double
    let stock: Int
    let tags: [String]
    let brand: String?
    let sku: String
    let weight: Int
    let dimensions: Dimensions
    let warrantyInformation: String
    let shippingInformation: String
    let availabilityStatus: String
    let reviews: [Review]
    let returnPolicy: String
    let minimumOrderQuantity: Int
    let meta: Meta
    let images: [String]
    let thumbnail: String
}

// MARK: - Dimensions
struct Dimensions:Codable,Hashable {
    let width: Double
    let height: Double
    let depth: Double
}

// MARK: - Meta
struct Meta:Codable,Hashable {
    let createdAt: String
    let updatedAt: String
    let barcode: String
    let qrCode: String
}

// MARK: - Review
struct Review:Codable,Hashable {
    let rating: Int
    let comment: String
    let date: String
    let reviewerName: String
    let reviewerEmail: String
}


extension Product {
    var discountedPrice: Double {
        price * (1 - discountPercentage / 100)
    }
    
    var formattedPrice: String {
        String(format: "$%.2f", price)
    }
    
    var formattedDiscountedPrice: String {
        String(format: "$%.2f", discountedPrice)
    }
    
    var hasDiscount: Bool {
        discountPercentage > 0
    }
}
