//
//  ProductListHeaderView.swift
//  ProductShop
//
//  Created by Saida Mammadova on 27.08.26.
//

import SwiftUI

struct ProductListHeaderView: View {
    
    @Binding var searchText: String
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            bannerSection
            searchBar
        }
    }
    
    private var bannerSection: some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack {
                Text("Good morning")
                    .font(.subheadline)
                    .foregroundStyle(.white.opacity(0.8))
                
                Spacer()
                
                Text("20% OFF")
                    .font(.caption)
                    .fontWeight(.semibold)
                    .foregroundStyle(.white)
                    .padding(.horizontal, 12)
                    .padding(.vertical, 6)
                    .background(Color.appOrange)
                    .clipShape(Capsule())
            }
            
            Text("Find your next favorite product")
                .font(.title2)
                .fontWeight(.bold)
                .foregroundStyle(.white)
            
            Text("Fresh picks for you")
                .font(.subheadline)
                .foregroundStyle(Color.appOrange)
        }
        .padding(20)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color(red: 0.16, green: 0.13, blue: 0.11))
        .clipShape(RoundedRectangle(cornerRadius: 20))
    }
    
    private var searchBar: some View {
        HStack {
            Image(systemName: "magnifyingglass")
                .foregroundStyle(.secondary)
            
            TextField("Search products", text: $searchText)
        }
        .padding(12)
        .background(Color(.white))
        .clipShape(RoundedRectangle(cornerRadius: 12))
    }
}

#Preview {
    ProductListHeaderView(searchText: .constant(""))
        .padding()
}
