//
//  CategoryTabsView.swift
//  ProductShop
//
//  Created by Saida Mammadova on 27.08.26.
//

import SwiftUI

struct CategoryTabsView: View {
    
    let categories: [CategoryItem]
    let selectedCategory: CategoryItem?
    let onSelect: (CategoryItem?) -> Void
    
    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 10) {
                tabButton(title: "All", isSelected: selectedCategory == nil) {
                    onSelect(nil)
                }
                
                ForEach(categories) { category in
                    tabButton(title: category.name, isSelected: selectedCategory == category) {
                        onSelect(category)
                    }
                }
            }
            .padding(.horizontal)
        }
    }
    
    private func tabButton(title: String, isSelected: Bool, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Text(title)
                .font(.subheadline)
                .fontWeight(.semibold)
                .foregroundStyle(isSelected ? .white : .primary)
                .padding(.horizontal, 16)
                .padding(.vertical, 10)
                .background(isSelected ? Color.appOrange : Color(.categoryBG))
                .clipShape(Capsule())
        }
    }
}

#Preview {
    CategoryTabsView(
        categories: [
            CategoryItem(slug: "beauty", name: "Beauty"),
            CategoryItem(slug: "furniture", name: "Home"),
            CategoryItem(slug: "laptops", name: "Tech")
        ],
        selectedCategory: nil,
        onSelect: { _ in }
    )
}
