//
//  DataFetcher.swift
//  BlossomApp
//
//  Created by Ajay teja on 05/02/26.
//

import Foundation
// https://api.themoviedb.org/3/trending/movie/day?api_key=dabd42477aa5a389d743d2ef9b4b2920
// https://api.themoviedb.org/3/movie/top_rated?api_key=dabd42477aa5a389d743d2ef9b4b2920
struct DataFetcher {
    let tmdbBaseUrl = ApiConfig.shared?.TMDBbaseUrl
    let tmdbAPIKey = ApiConfig.shared?.APIKey
    
    func fetchData(media: String, type: String) async throws -> [Title] {
        guard let url = try buildURL(type: "\(type)", media: "\(media)") else {
            throw NetWorkErrors.urlBuildFailed
        }
        do {
            var (data, response) = try await URLSession.shared.data(from: url, delegate: nil)
            if let response = response as? HTTPURLResponse {
                let decoder = JSONDecoder()
                decoder.keyDecodingStrategy = .convertFromSnakeCase
                return try decoder.decode(ApiObject.self, from: data).results
            } else {
                throw NetWorkErrors.badURLResponse(err: NSError())
            }
       } catch(let error) {
            throw NetWorkErrors.badURLResponse(err: error)
        }
    }
    
    func buildURL(type: String,media: String) throws -> URL? {
        guard let url = tmdbBaseUrl else {
            throw NetWorkErrors.urlBuildFailed
        }
        guard let ApiKey = tmdbAPIKey else {
            throw NetWorkErrors.missingConfig
        }
        var path: URL?
        if type == "trending" {
            guard let fetchedUrl = URL(string: url)?
             .appending(path: "/3/trending/\(media)/day")
             .appending(queryItems: [URLQueryItem(name: "api_key", value: ApiKey)]) else {
                throw NetWorkErrors.missingConfig
            }
            path = fetchedUrl
            return fetchedUrl
        } else if type == "top_rated" {
            guard let fetchedUrl = URL(string: url)?
                .appending(path: "3/\(media)/top_rated")
                .appending(queryItems: [URLQueryItem(name: "api_key", value: "dabd42477aa5a389d743d2ef9b4b2920")]) else {
                throw NetWorkErrors.missingConfig
            }
            path = fetchedUrl
            return fetchedUrl
        }
        return path
    }
}
