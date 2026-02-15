//
//  Constants.swift
//  BlossomApp
//
//  Created by Ajay teja on 04/02/26.
//

import Foundation
import SwiftUI

struct Constants {
    static let homeString = "Home"
    static let upcomingString = "Upcoming"
    static let searchString = "Search"
    static let downloadString = "Download"
    static let playString = "Play"
    static let trendingMovies = "Trending movies"
    static let trendingTvStrings = "Trending Tv"
    static let topRatedMoviesString = "Top Rated Movies"
    static let topRatedTvString = "Top Rated Tv shows"
    
    static let homeIconString = "house"
    static let upcomingIconString = "play.circle"
    static let searchIconString = "magnifyingglass"
    static let downloadIconString = "arrow.down.to.line"
    
    static let testStringUrl = "https://image.tmdb.org/t/p/w500/nnl6OWkyPpuMm595hmAxNW3rZFn.jpg"
    static let testStringUrl2 = "https://image.tmdb.org/t/p/w500/d5iIlFn5s0ImszYzBPb8JPIfbXD.jpg"
    static let testStringUrl3 = "https://image.tmdb.org/t/p/w500/qJ2tW6WMUDux911r6m7haRef0WH.jpg"
    
    static func appendpath(movies: [Title]) -> [Title] {
        var titles:[Title] = []
        for var title in movies {
            title.posterPath = "https://image.tmdb.org/t/p/w500" + (title.posterPath ?? "")
            titles.append(title)
        }
        return titles
    }
}

extension Text {
    func ghostView() -> some View {
        self
            .bold()
            .frame(width: 100,height: 50)
            .foregroundStyle(.buttonText)
            .background {
                RoundedRectangle(cornerRadius: 20, style: .continuous)
                    .stroke(.buttonBorder,lineWidth: 5)
            }
    }
}
