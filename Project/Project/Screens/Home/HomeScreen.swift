import SwiftUI

struct HomeScreen: View {
    @ObservedObject var vm: FetchViewModel

    var body: some View {
        ScrollView(.vertical, showsIndicators: false) {
            VStack(alignment: .leading, spacing: 20) {
                BannerView()
                CategoryContainer(vm: vm)
             
                SearchBox(
                    searchText: $vm.searchText
                )

                CardsContainer(vm: vm)
            }

        }.padding().background(.softIvory).task {
            await vm.loadInitialData()
        }

    }
}
#Preview {
    HomeScreen(vm: FetchViewModel())
}
