//
//  ProductViewModel.swift
//  network
//
//  Created by azer on 25.08.26.
//

import SwiftUI

@Observable class ProductViewModel {
    var products : [Product]?
   
    
    
    func getProducts(for category:String) async {
        do{
            let products = try await Service.getProducts(category)
            
            self.products = products.products
            
            print(products)
           
        }catch(let error){
            print(error.localizedDescription)
        }
    }
}
