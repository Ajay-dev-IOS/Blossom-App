//
//  HomeView.swift
//  BlossomApp
//
//  Created by Ajay teja on 04/02/26.
//

import SwiftUI

struct HomeView: View {
    var headTitle: String = Constants.testStringUrl
    @State var titlenavigationPathDetails = NavigationPath()
    @State var movies:[Title] = []
    @State var tv :[Title] = []
    @ObservedObject var vm = HomeViewModel()
    
    var body: some View {
        NavigationStack(path: $titlenavigationPathDetails) {
            ScrollView {
                switch vm.homeStatus {
                case .notStarted:
                    EmptyView()
                case .fetching:
                    ProgressView()
                case .success:
                    VStack{
                        AsyncImage(url: URL(string: vm.heroTitle.posterPath ?? headTitle)) { image in
                            image
                                .resizable()
                                .scaledToFit()
                                .overlay {
                                    LinearGradient(stops: [Gradient.Stop(color: .clear, location: 0.8),Gradient.Stop(color: .gradient, location: 1)], startPoint: .top, endPoint: .bottom)
                                }
                        } placeholder: {
                            ProgressView()
                                .frame(width: UIScreen.main.bounds.width/2, height: UIScreen.main.bounds.height/2)
                        }
                        HStack {
                            Button {
                                titlenavigationPathDetails.append(vm.heroTitle)
                            } label: {
                                Text(Constants.playString)
                                    .ghostView()
                            }
                            Button {
                                
                            } label: {
                                Text(Constants.downloadString)
                                    .ghostView()
                            }
                            
                        }
                        HorizantalListView(headerTitle: Constants.trendingMovies, titles: vm.movies)
                        HorizantalListView(headerTitle: Constants.trendingTvStrings, titles: vm.tv)
                        HorizantalListView(headerTitle: Constants.topRatedTvString, titles: vm.moviesRated)
                        HorizantalListView(headerTitle: Constants.topRatedMoviesString, titles: vm.tvRated)
                        
                    }
                case .failed(let error):
                    Text("Error: \(error)")
                }
            }
            .onAppear {
                Task {
                    await vm.fetchTitles()
                    try await Task.sleep(nanoseconds: 300_000_000)
                    vm.fetchMovies()
                }
            }.navigationDestination(for: Title.self) { title in
                titleDetailView(title: title)
        }
        }
    }
}


#Preview {
    HomeView()
}
