//
//  DiscountBannerView.swift
//  network
//
//  Created by azer on 21.08.26.
//

import SwiftUI

struct DiscountBannerView: View {
    var body: some View {
        VStack(alignment: .leading,spacing: 7){
            Text("Good morning")
                .font(.system(size: 12))
                .foregroundStyle(.welcome)
            Text("Find your next favorite\n product")
                .font(.system(size: 22))
                .fontWeight(.bold)
                .foregroundStyle(.white)
            Text("Fresh picks for you")
                .font(.system(size: 12))
                .fontWeight(.medium)
                .foregroundStyle(.promoText)
        }
        .padding(16)
        .frame(maxWidth: .infinity,alignment: .leading)
        .frame(height: 128)
        .background(.discountBg)
        .clipShape(RoundedRectangle(cornerRadius: 22))
        .overlay(alignment:.topTrailing) {
            ZStack{
                Text("20% OFF")
                    .font(.system(size: 12))
                    .fontWeight(.semibold)
                    .foregroundStyle(.white)
            }
            .frame(width: 84,height: 28)
            .background(.main)
            .clipShape(RoundedRectangle(cornerRadius: 14))
            .padding(20)
        }
        
       
    }
}

#Preview {
    DiscountBannerView()
}
