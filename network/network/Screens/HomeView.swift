//
//  HomeView.swift
//  network
//
//  Created by azer on 21.08.26.
//

import SwiftUI

struct HomeView: View {
    @State private var categoryVM = CategoryViewModel()
    var body: some View {
        ScrollView{
            DiscountBannerView()
            
            ScrollView(.horizontal){
                ForEach(categoryVM.categories ?? [],id: \.self){ category in
                    Text(category)
                }
            }
            
        }
        .task {
            await categoryVM.getCategories()
        }
    }
}

#Preview {
    HomeView()
}
