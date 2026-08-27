//
//  ProductApi.swift
//  ProductShop
//
//  Created by Saida Mammadova on 27.08.26.
//

import Foundation

struct ProductAPI {
    
    private static let baseURL = "https://dummyjson.com"
    
    // url stringi duzeldirik ve urle ceviririk sonra decode edib return edirik
    static func fetchCategories() async throws -> [CategoryItem] {
        guard let url = URL(string: "\(baseURL)/products/categories") else {
            throw URLError(.badURL)
        }
        let (data, _) = try await URLSession.shared.data(from: url)
        return try JSONDecoder().decode([CategoryItem].self, from: data)
    }
    
    static func fetchProducts(category: String?) async throws -> [Product] {
        let urlString: String
        if let category {
            urlString = "\(baseURL)/products/category/\(category)"
        } else {
            urlString = "\(baseURL)/products"
        }
        
        guard let url = URL(string: urlString) else {
            throw URLError(.badURL)
        }
        
        let (data, _) = try await URLSession.shared.data(from: url)
        let response = try JSONDecoder().decode(ProductListResponse.self, from: data)
        return response.products
    }
}
