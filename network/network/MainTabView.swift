//
//  ContentView.swift
//  network
//
//  Created by azer on 21.08.26.
//

import SwiftUI

struct MainTabView: View {
    @State private var favoriteVM = FavoriteViewModel()
    var body: some View {
        TabView {
            Tab {
                NavigationStack {
                    HomeView()
                }

            } label: {
                Image(systemName: "house")
            }
            Tab {
                NavigationStack {
                    FavoritesView()
                }
            } label: {
                Image(systemName: "heart")
            }
            Tab {

            } label: {
                Image(systemName: "square")
            }
            Tab {

            } label: {
                Image(systemName: "circle")
            }
        }
        .tint(.main)
        .environment(favoriteVM)
    }
}

#Preview {
    MainTabView()
}
