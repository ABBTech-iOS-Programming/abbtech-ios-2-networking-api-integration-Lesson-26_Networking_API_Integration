import SwiftUI

struct CategoryContainer:View {
    var body: some View {
        ScrollView(.horizontal) {
            LazyHStack(alignment:.center,spacing: 10) {
                CategoryCard(category: "All")
                CategoryCard(category: "Beauty")
                CategoryCard(category: "Home")
                CategoryCard(category: "Teach")
            }
        }
    }
}
#Preview {
    CategoryContainer()
}
