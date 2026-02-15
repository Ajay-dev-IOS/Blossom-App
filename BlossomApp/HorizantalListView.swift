//
//  HorizantalListView.swift
//  BlossomApp
//
//  Created by Ajay teja on 04/02/26.
//

import SwiftUI

struct HorizantalListView: View {
    var headerTitle:String
    var titles:[Title] = []
    var body: some View {
        VStack(alignment: .leading) {
            Text(headerTitle)
            ScrollView(.horizontal) {
                LazyHStack {
                    ForEach(titles) { title in
                        AsyncImage(url: URL(string: title.posterPath ?? "")) { image in
                            image
                                .resizable()
                                .scaledToFit()
                                
                        } placeholder: {
                            ProgressView()
                        }

                        
                    }.frame(width: 120,height: 200)
                    
                }
            }
        }.frame(height: 250)
            .padding()
    }
}

#Preview {
    HorizantalListView(headerTitle: Constants.trendingMovies)
}
