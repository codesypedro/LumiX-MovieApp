//
//  CoreDataManager.swift
//  MovieApp
//
//  Created by Pedro Lucas on 03/12/25.
//

import Foundation
import CoreData

class CoreDataManager {
    
    static let shared = CoreDataManager()

    let container: NSPersistentContainer

    private init() {
        container = NSPersistentContainer(name: "MovieAppDataModel")
        container.loadPersistentStores { _, error in
            if let error = error {
                fatalError("Erro ao carregar Core Data: \(error)")
            }
        }
    }

    // MARK: - Save Context
    func save() {
        let context = container.viewContext
        if context.hasChanges {
            do {
                try context.save()
            } catch {
                print("Erro ao salvar Core Data:", error)
            }
        }
    }

    // MARK: - Add Favorite
    func addFavorite(movie: Movie) {
        let context = container.viewContext

        let fav = FavoriteMovie(context: context)
        fav.id = Int64(movie.id)
        fav.title = movie.title
        fav.posterPath = movie.posterPath
        fav.voteAverage = movie.voteAverage
        fav.releaseDate = movie.releaseDate
        
        // overview pode não existir na classe gerada,
        // então usamos KVC para evitar erro de compilação
        fav.setValue(movie.overview, forKey: "overview")

        save()
    }

    // MARK: - Remove Favorite
    func removeFavorite(id: Int) {
        let context = container.viewContext

        let request: NSFetchRequest<FavoriteMovie> = FavoriteMovie.fetchRequest()
        request.predicate = NSPredicate(format: "id == %d", id)

        if let result = try? context.fetch(request).first {
            context.delete(result)
            save()
        }
    }

    // MARK: - Check if a movie is favorite
    func isFavorite(id: Int) -> Bool {
        let context = container.viewContext

        let request: NSFetchRequest<FavoriteMovie> = FavoriteMovie.fetchRequest()
        request.predicate = NSPredicate(format: "id == %d", id)

        let count = (try? context.count(for: request)) ?? 0
        return count > 0
    }

    // MARK: - List all favorites
    func getFavorites() -> [FavoriteMovie] {
        let context = container.viewContext
        let request: NSFetchRequest<FavoriteMovie> = FavoriteMovie.fetchRequest()
        return (try? context.fetch(request)) ?? []
    }
}

