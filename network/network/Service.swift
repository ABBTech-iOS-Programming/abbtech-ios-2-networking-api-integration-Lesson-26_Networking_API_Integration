//
//  Service.swift
//  network
//
//  Created by azer on 21.08.26.
//

import SwiftUI


final class Service{
    static func getCategories() async throws -> [String] {
        let urlString = "https://dummyjson.com/products/category-list"
        
        guard let url = URL(string: urlString) else {
            
            throw ErrorCases.invalidURL
        }
        
        let (data,response) = try await URLSession.shared.data(from: url)
        
        guard let response = response as? HTTPURLResponse,
              response.statusCode == 200 else {
            throw ErrorCases.invalidResponse
        }
        
        
        do{
            let decoder = JSONDecoder()
            return try decoder.decode([String].self, from: data)
          
        }catch{
            throw ErrorCases.invalidData
        }
        
        
    }
    
    static func getProducts(_ categoryName:String) async throws -> ProductResponse {
        let urlString = categoryName == "All" ? "https://dummyjson.com/products":"https://dummyjson.com/products/category/\(categoryName)"
        
        guard let url = URL(string: urlString) else{
            throw ErrorCases.invalidURL
        }
        
        let (data,response) = try await URLSession.shared.data(from: url)
        
        guard let response = response as? HTTPURLResponse,
              response.statusCode == 200 else{
            throw ErrorCases.invalidResponse
        }
        
        do{
            let decoder = JSONDecoder()
            return try decoder.decode(ProductResponse.self, from: data)
        }
        catch{
            throw ErrorCases.invalidData
        }
    }
}



enum ErrorCases:LocalizedError{
    case invalidURL
    
    case invalidResponse
    
    case invalidData
    
    var errorDescription: String? {
        switch self{
            case .invalidURL: return "Invalid url"
            case .invalidResponse: return "invalid response"
            case .invalidData: return "Invalid data"
        }
    }
    
}
