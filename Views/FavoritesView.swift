//
//  FavoritesView.swift
//  MovieApp
//
//  Created by Pedro Lucas on 03/12/25.
//

import SwiftUI

struct FavoritesView: View {

    @State private var favorites: [FavoriteMovie] = []
    private let coreData = CoreDataManager.shared

    var body: some View {
        NavigationStack {
            List(favorites, id: \.id) { fav in
                HStack {
                    if let path = fav.posterPath,
                       let url = URL(string: "https://image.tmdb.org/t/p/w500\(path)") {
                        AsyncImage(url: url) { img in
                            img.resizable().scaledToFill()
                        } placeholder: {
                            Color.gray.opacity(0.3)
                        }
                        .frame(width: 70, height: 100)
                        .clipShape(RoundedRectangle(cornerRadius: 8))
                    }

                    VStack(alignment: .leading) {
                        Text(fav.title ?? "")
                            .font(.headline)

                        Text("Nota: \(fav.voteAverage)")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                }
            }
            .navigationTitle("Favoritos")
            .onAppear {
                favorites = coreData.getFavorites()
            }
        }
    }
}

