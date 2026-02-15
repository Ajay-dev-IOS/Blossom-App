//
//  titleDetailView.swift
//  BlossomApp
//
//  Created by Ajay teja on 14/02/26.
//

import SwiftUI

struct titleDetailView: View {
    var title:Title = Title()
    var body: some View {
        ScrollView {
            LazyVStack(alignment: .leading) {
                AsyncImage(url: URL(string: title.posterPath ?? "")) { image in
                    image
                        .resizable()
                        .overlay {
                            LinearGradient(stops: [Gradient.Stop(color: .clear, location: 0.8), Gradient.Stop(color: .gradient, location: 1)], startPoint: .top, endPoint: .bottom)
                        }
                } placeholder: {
                    ProgressView()
                }.frame(width: UIScreen.main.bounds.width, height: UIScreen.main.bounds.height * 0.6)
                Text(title.title ?? "").font(.title).fontWeight(.medium).padding()
                Text(title.overview ?? "").font(.body).fontWeight(.medium).padding()
            }
        }
    }
}

#Preview {
    titleDetailView()
}
