import SwiftUI

struct MainView: View {
    
    @State private var selectedTab = 0
    @State private var favoritesManager = FavoritesManager()
    
    var body: some View {
        TabView(selection: $selectedTab) {
            NavigationStack {
                ProductListView()
                    .navigationDestination(for: Product.self) { product in
                        ProductDetailView(product: product)
                    }
            }
            .tabItem {
                Image(systemName: "house.fill")
            }
            .tag(0)
            
            NavigationStack {
                FavoritesView()
                    .navigationDestination(for: Product.self) { product in
                        ProductDetailView(product: product)
                    }
            }
            .tabItem {
                Image(systemName: "heart.fill")
            }
            .tag(1)

            NavigationStack {
                EmptyStateView(message: "Soon")
                    .navigationTitle("Cart")
                    .navigationBarTitleDisplayMode(.inline)
            }
            .tabItem {
                Image(systemName: "cart")
            }
            .tag(2)

            NavigationStack {
                EmptyStateView(message: "Soon")
                    .navigationTitle("Profile")
                    .navigationBarTitleDisplayMode(.inline)
            }
            .tabItem {
                Image(systemName: "person")
            }
            .tag(3)
        }
        .tint(Color.appOrange)
        .environment(favoritesManager)
    }
}

#Preview {
    MainView()
}
