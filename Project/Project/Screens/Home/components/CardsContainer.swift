import SwiftUI

struct CardsContainer: View {

    @ObservedObject var vm: FetchViewModel

    private let columns = [
        GridItem(.flexible(), spacing: 10),
        GridItem(.flexible(), spacing: 10)
    ]

    var body: some View {
        LazyVGrid(
            columns: columns,
            spacing: 10
        ) {
            ForEach(vm.filteredProducts) { product in
                ProductCard()
            }
        }
    }
}
