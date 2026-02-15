//
//  ContentView.swift
//  BlossomApp
//
//  Created by Ajay teja on 04/02/26.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            Tab(Constants.homeString,systemImage: Constants.homeIconString) {
                HomeView()
            }
            Tab(Constants.upcomingString,systemImage: Constants.upcomingIconString) {
                Text("upcoming")
            }
            Tab(Constants.searchString,systemImage: Constants.searchIconString) {
                Text("Search")
            }
            Tab(Constants.downloadString,systemImage: Constants.downloadIconString) {
                Text("Download")
            }
        }.onAppear {
            print(ApiConfig.shared?.APIKey)
        }
    }
}

#Preview {
    ContentView()
}
