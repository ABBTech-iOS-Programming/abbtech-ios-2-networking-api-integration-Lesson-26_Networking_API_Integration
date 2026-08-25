//
//  HomeView.swift
//  network
//
//  Created by azer on 21.08.26.
//

import SwiftUI

struct HomeView: View {
    @State private var categoryVM = CategoryViewModel()
    @State private var selectedCategory = "All"
    
    var body: some View {
        ScrollView(showsIndicators: false){
            DiscountBannerView()
            
            ScrollView(.horizontal, showsIndicators: false) {
                LazyHStack {
                    ForEach(["All"] + (categoryVM.categories ?? []), id: \.self) { category in
                        CategoryView(isSelected: selectedCategory == category, category: category)
                            .onTapGesture {
                                selectedCategory = category
                            }
                    }
                }
                
            }
            .frame(maxWidth: .infinity)
            
            ProductListView(selectedCategory: selectedCategory)
            
        }
        .padding(.horizontal,24)
        .background(.screenBg)
        
        .task {
            await categoryVM.getCategories()
            
        }
        .refreshable {
            await categoryVM.getCategories()
        
        }
    }
}

#Preview {
    NavigationStack{
        HomeView()
    }
    
}
