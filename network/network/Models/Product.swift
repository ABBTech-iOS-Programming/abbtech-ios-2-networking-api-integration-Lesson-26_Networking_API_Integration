//
//  Product.swift
//  network
//
//  Created by azer on 21.08.26.
//


import SwiftUI



// MARK: - Welcome
struct ProductResponse {
    let products: [Product]
    let total: Int
    let skip: Int
    let limit: Int
}

// MARK: - Product
struct Product {
    let id: Int
    let title: String
    let description: String
    let category: Category
    let price: Double
    let discountPercentage: Double
    let rating: Double
    let stock: Int
    let tags: [Category]
    let brand: String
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

enum Category: String {
    case fragrances
    case perfumes
}

// MARK: - Dimensions
struct Dimensions {
    let width: Double
    let height: Double
    let depth: Double
}

// MARK: - Meta
struct Meta {
    let createdAt: CreatedAt
    let updatedAt: CreatedAt
    let barcode: String
    let qrCode: String
}

enum CreatedAt: String {
    case the20250430T094102053Z
}

// MARK: - Review
struct Review {
    let rating: Int
    let comment: String
    let date: CreatedAt
    let reviewerName: String
    let reviewerEmail: String
}
