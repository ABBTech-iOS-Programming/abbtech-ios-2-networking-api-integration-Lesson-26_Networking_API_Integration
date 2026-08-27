//
//  ProductTabBarView.swift
//  ProductShop
//
//  Created by Saida Mammadova on 27.08.26.
//

import SwiftUI

struct ProductTabBarView: View {
    
    @State private var selectedTab = 0
    
    private let icons = ["house.fill", "heart", "square", "circle"]
    
    var body: some View {
        HStack {
            ForEach(0..<icons.count, id: \.self) { index in
                Spacer()
                
                Image(systemName: icons[index])
                    .font(.system(size: 22))
                    .foregroundStyle(selectedTab == index ? Color.appOrange : .secondary)
                    .onTapGesture {
                        selectedTab = index
                    }
                
                Spacer()
            }
        }
        .padding(.vertical, 16)
        .background(.white)
        .shadow(color: .black.opacity(0.06), radius: 8, y: -2)
    }
}

#Preview {
    ProductTabBarView()
}
