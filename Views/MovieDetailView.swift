//
//  MovieDetailView.swift
//  MovieApp
//
//  Created by Pedro Lucas on 03/12/25.
//

import SwiftUI

struct MovieDetailView: View {

    @StateObject var vm: MovieDetailViewModel

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                
                if let url = vm.movie.posterURL {
                    AsyncImage(url: url) { img in
                        img.resizable().scaledToFit()
                    } placeholder: {
                        ProgressView()
                    }
                }

                HStack {
                    Text(vm.movie.title)
                        .font(.title)
                        .bold()

                    Spacer()

                    Button {
                        vm.toggleFavorite()
                    } label: {
                        Image(systemName: vm.isFavorite ? "star.fill" : "star")
                            .foregroundColor(vm.isFavorite ? .yellow : .gray)
                            .font(.system(size: 28))
                    }
                }

                Text("Nota: \(vm.movie.voteAverage, specifier: "%.1f")")
                    .font(.headline)

                if let overview = vm.movie.overview, !overview.isEmpty {
                    Text(overview)
                        .font(.body)
                        .padding(.top, 8)
                }

                if let date = vm.movie.releaseDate {
                    Text("Lançamento: \(date)")
                        .foregroundColor(.secondary)
                }
            }
            .padding()
        }
        .navigationTitle("Detalhes")
        .navigationBarTitleDisplayMode(.inline)
    }
}
