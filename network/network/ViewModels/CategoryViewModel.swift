//
//  CategoryViewModel.swift
//  network
//
//  Created by azer on 21.08.26.
//



import SwiftUI

@Observable class CategoryViewModel {
    var categories : [String]?
    
    
    func getCategories() async {
        do{
            let categories = try await Service.getCategories()
            
            self.categories = categories
           
        }catch(let error){
            print(error.localizedDescription)
        }
    }
}

