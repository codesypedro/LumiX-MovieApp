//
//  ContentView.swift
//  MovieApp
//
//  Created by Pedro Lucas on 03/12/25.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            
            MovieListView()
                .tabItem {
                    Label("Filmes", systemImage: "film")
                }

            FavoritesView()
                .tabItem {
                    Label("Favoritos", systemImage: "star.fill")
                }
        }
    }
}

#Preview {
    ContentView()
}
