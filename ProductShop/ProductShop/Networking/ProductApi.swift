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

    // Tək məhsulu id ilə çəkir
    static func fetchProduct(id: Int) async throws -> Product {
        guard let url = URL(string: "\(baseURL)/products/\(id)") else {
            throw URLError(.badURL)
        }
        let (data, _) = try await URLSession.shared.data(from: url)
        return try JSONDecoder().decode(Product.self, from: data)
    }

    // Bir neçə id-ni paralel çəkib, verilən sıraya görə qaytarır
    static func fetchProducts(ids: [Int]) async throws -> [Product] {
        try await withThrowingTaskGroup(of: Product.self) { group in
            for id in ids {
                group.addTask { try await fetchProduct(id: id) }
            }

            var fetched: [Product] = []
            for try await product in group {
                fetched.append(product)
            }
            return ids.compactMap { id in fetched.first { $0.id == id } }
        }
    }
}
