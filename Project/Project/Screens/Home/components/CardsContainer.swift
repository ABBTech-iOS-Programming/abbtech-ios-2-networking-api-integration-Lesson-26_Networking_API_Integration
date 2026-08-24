import SwiftUI

struct CardsContainer: View {
    let columns = [
        GridItem(.flexible()),
        GridItem(.flexible()),
    ]
    var body: some View {
        LazyVGrid(columns: columns,spacing: 10) {
            ProductCard()
            ProductCard()
            ProductCard()
            ProductCard()
            ProductCard()
            ProductCard()
            ProductCard()
            ProductCard()
        }
    }
}
