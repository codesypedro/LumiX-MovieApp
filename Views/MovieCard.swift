//
//  MovieCard.swift
//  MovieApp
//
//  Created by Pedro Lucas on 03/12/25.
//

import SwiftUI

struct MovieCard: View {
    let movie: Movie

    var body: some View {
        VStack {
            if let url = movie.posterURL {
                AsyncImage(url: url) { img in
                    img.resizable().scaledToFill()
                } placeholder: {
                    ProgressView()
                }
                .frame(height: 220)
                .clipped()
                .cornerRadius(12)
            } else {
                Color.gray.frame(height: 220).cornerRadius(12)
            }

            Text(movie.title)
                .font(.headline)
                .lineLimit(2)
                .multilineTextAlignment(.center)
                .padding(.horizontal, 4)
        }
    }
}

#Preview {
    MovieCard(movie: Movie(
        id: 1,
        title: "Exemplo",
        overview: "desc",
        posterPath: "/x.png",
        voteAverage: 7.0,
        releaseDate: "2024-01-01"
    ))
}
