//
//  ContentView.swift
//  network
//
//  Created by azer on 21.08.26.
//

import SwiftUI

struct MainTabView: View {
    
    var body: some View {
        TabView{
            Tab {
                NavigationStack{
                    HomeView()
                }
               
            } label: {
                Image(systemName: "house")
            }
            Tab {
               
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
        .tint(.teal)
    }
}




#Preview {
    MainTabView()
}

