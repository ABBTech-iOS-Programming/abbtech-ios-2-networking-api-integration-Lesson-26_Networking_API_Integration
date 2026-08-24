//
//  CategoryView.swift
//  network
//
//  Created by azer on 24.08.26.
//

import SwiftUI

struct CategoryView: View {
    var isSelected:Bool
    var category:String
    
    var body: some View {
        ZStack{
            Text(category)
                .font(.system(size: 12))
                .fontWeight(.semibold)
                .foregroundStyle(isSelected ? .white : .black)
            
        }
        .frame(height: 38)
        .padding(.horizontal,22)
        .background(isSelected ? .main:.bg)
        .clipShape(RoundedRectangle(cornerRadius: 20))
        
    }
}

#Preview {
    CategoryView(isSelected: false,category: "sdfsafds")
}
