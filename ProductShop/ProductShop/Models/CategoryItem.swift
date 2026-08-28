//
//  CategoryItem.swift
//  ProductShop
//
//  Created by Saida Mammadova on 27.08.26.
//

import Foundation

struct CategoryItem: Identifiable, Hashable, Decodable {
    let slug: String
    let name: String
    
    var id: String { slug }
}
