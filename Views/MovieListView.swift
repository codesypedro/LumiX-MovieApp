//
//  MovieListView.swift
//  MovieApp
//
//  Created by Pedro Lucas on 03/12/25.
//

import SwiftUI

struct MovieListView: View {

    @StateObject private var vm = MovieListViewModel()
    @State private var selectedCategory = "popular"

    let categories = [
        ("Popular", "popular"),
        ("Top Rated", "top_rated"),
        ("Upcoming", "upcoming"),
        ("Em Cartaz", "now_playing")
    ]

    var body: some View {
        NavigationStack {
            VStack {

                SearchBar(text: $vm.query)
                Button("Buscar") {
                    Task { await vm.search() }
                }
                .buttonStyle(.borderedProminent)

                ScrollView(.horizontal) {
                    HStack(spacing: 16) {
                        ForEach(categories, id: \.1) { label, key in
                            Button {
                                selectedCategory = key
                                Task { await vm.load(category: key) }
                            } label: {
                                Text(label)
                                    .padding(.horizontal, 12)
                                    .padding(.vertical, 6)
                                    .background(selectedCategory == key ? .blue : .gray.opacity(0.3))
                                    .foregroundColor(.white)
                                    .cornerRadius(10)
                            }
                        }
                    }
                    .padding(.horizontal)
                }

                if vm.loading {
                    ProgressView().padding(.top, 20)
                } else {
                    ScrollView {
                        LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 20) {

                            ForEach(vm.movies) { movie in
                                NavigationLink {
                                    MovieDetailView(vm: MovieDetailViewModel(movie: movie))
                                } label: {
                                    MovieCard(movie: movie)
                                }
                            }
                        }
                        .padding()
                    }
                }
            }
            .navigationTitle("Filmes")
            .onAppear {
                Task { await vm.load(category: selectedCategory) }
            }
        }
    }
}

#Preview {
    MovieListView()
}
