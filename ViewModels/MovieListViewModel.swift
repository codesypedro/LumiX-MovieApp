//
//  MovieListViewModel.swift
//  MovieApp
//
//  Created by Pedro Lucas on 03/12/25.
//

import Foundation
import Combine

@MainActor
class MovieListViewModel: ObservableObject {

    @Published var movies: [Movie] = []
    @Published var query: String = ""
    @Published var loading = false

    private let service = MovieService()

    func load(category: String) async {
        loading = true
        do {
            movies = try await service.fetchMovies(category: category)
        } catch {
            movies = []
        }
        loading = false
    }

    func search() async {
        guard !query.isEmpty else { return }
        loading = true
        do {
            movies = try await service.searchMovies(query: query)
        } catch {
            movies = []
        }
        loading = false
    }
}

