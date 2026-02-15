//
//  HomeViewModel.swift
//  BlossomApp
//
//  Created by Ajay teja on 05/02/26.
//

import Foundation
import Combine
internal import CoreData

enum FetchStatus {
    case notStarted
    case fetching
    case success
    case failed(error: Error)
}

class HomeViewModel: ObservableObject {
    
    let context = PersistantController.shared.container.viewContext
    @Published var movies:[Title] = []
    @Published var tv:[Title] = []
    @Published var moviesRated: [Title] = []
    @Published var tvRated: [Title] = []
    var heroTitle: Title = Title()
    var datafetcher = DataFetcher()
    @Published private(set) var homeStatus: FetchStatus = .notStarted
    
    func fetchTitles()async{
        homeStatus = .fetching
        if movies.isEmpty {
            do {
                async let movies = datafetcher.fetchData(media: "movie",type: "trending")
                async let tv = datafetcher.fetchData(media: "tv", type: "trending")
                async let tvrated = datafetcher.fetchData(media: "tv", type:"top_rated")
                async let movierated = datafetcher.fetchData(media: "movie", type: "top_rated")
                let moviesruesult = try await movies
                let tvresult = try await tv
                let tvratedresult = try await tvrated
                let movratedResult = try await movierated
                
                   // self.movies = Constants.appendpath(movies: moviesruesult)
                    save(Constants.appendpath(movies: moviesruesult))
                
                
                
                await MainActor.run(body: {
                    self.tv = Constants.appendpath(movies: tvresult)
                })
                await MainActor.run(body: {
                    self.tvRated =  Constants.appendpath(movies: tvratedresult)
                })
                await MainActor.run(body: {
                    self.moviesRated =  Constants.appendpath(movies: movratedResult)
                })
                homeStatus = .success
            } catch(let error) {
                print(error)
                homeStatus = .failed(error: error)
            }
        } else {
            homeStatus = .success
        }
        
    }
    
    func save(_ movies: [Title]) {
        movies.forEach { movie in
            guard let movieID = movie.id else {return}
            let entity = MoviesList(context: context)
            entity.id = Int64(movieID)
            entity.name = movie.name
            entity.title = movie.title
            entity.posterpath = movie.posterPath
            entity.overview = movie.overview
        }
        try? context.save()
    }
    
    func fetchMovies() {
        homeStatus = .success
        let request: NSFetchRequest<MoviesList> = MoviesList.fetchRequest()
        request.sortDescriptors = [ NSSortDescriptor(keyPath: \MoviesList.title, ascending: true)]
        do {
            let entities = try context.fetch(request)
            movies = entities.map({ entity in
                Title(id: Int(entity.id),
                      title: entity.title,
                      name: entity.name,
                      overview: entity.overview,
                      posterPath: entity.posterpath)
                       
                      
            })
            if let title = self.movies.randomElement() {
                self.heroTitle = title
            }
            
        } catch {
            print(error.localizedDescription)
        }
    }
    
}
