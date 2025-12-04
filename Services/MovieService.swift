//
//  MovieService.swift
//  MovieApp
//
//  Created by Pedro Lucas on 03/12/25.
//

import Foundation

class MovieService {

    private let apiKey = "6fc0d97c1d5dde094517087c866d1dcb"

    private func makeRequest(url: URL) async throws -> Data {
        print("➡️ Requesting:", url.absoluteString)

        let (data, response) = try await URLSession.shared.data(from: url)

        if let http = response as? HTTPURLResponse {
            print("⬅️ HTTP:", http.statusCode)
        }

        print("⬅️ Bytes:", data.count)
        return data
    }

    func fetchMovies(category: String) async throws -> [Movie] {
        let urlString =
        "https://api.themoviedb.org/3/movie/\(category)?api_key=\(apiKey)&language=pt-BR&page=1"

        let url = URL(string: urlString)!
        let data = try await makeRequest(url: url)
        return try JSONDecoder().decode(MovieResponse.self, from: data).results
    }

    func searchMovies(query: String) async throws -> [Movie] {
        let q = query.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? ""
        
        let urlString =
        "https://api.themoviedb.org/3/search/movie?query=\(q)&api_key=\(apiKey)&language=pt-BR&page=1"

        let url = URL(string: urlString)!
        let data = try await makeRequest(url: url)
        return try JSONDecoder().decode(MovieResponse.self, from: data).results
    }
}

