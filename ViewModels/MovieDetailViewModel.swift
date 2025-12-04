//
//  MovieDetailViewModel.swift
//  MovieApp
//
//  Created by Pedro Lucas on 03/12/25.
//

import Foundation
import Combine

@MainActor
class MovieDetailViewModel: ObservableObject {
    
    @Published var movie: Movie
    @Published var isFavorite: Bool = false

    private let coreData = CoreDataManager.shared
    
    init(movie: Movie) {
        self.movie = movie
        self.isFavorite = coreData.isFavorite(id: movie.id)
    }
    
    func toggleFavorite() {
        if isFavorite {
            coreData.removeFavorite(id: movie.id)
            isFavorite = false
        } else {
            coreData.addFavorite(movie: movie)
            isFavorite = true
        }
    }
}

