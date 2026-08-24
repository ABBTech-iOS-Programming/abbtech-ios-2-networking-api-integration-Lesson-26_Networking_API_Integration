import SwiftUI

struct CategoryContainer: View {
    @ObservedObject var vm: FetchViewModel

    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            LazyHStack(alignment: .center, spacing: 10) {
                CategoryCard(
                    category: "All",
                    isSelected: vm.selectedCategory == nil
                ) {
                    Task {
                        await vm.selectCategory(nil)
                    }
                }

                ForEach(vm.categories, id: \.self) { item in
                    CategoryCard(
                        category: item,
                        isSelected: vm.selectedCategory == item
                    ) {
                        Task {
                            await vm.selectCategory(item)
                        }
                    }
                }
            }
        }
    }
}
