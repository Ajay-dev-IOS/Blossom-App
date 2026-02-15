//
//  Title.swift
//  BlossomApp
//
//  Created by Ajay teja on 05/02/26.
//

import Foundation

struct ApiObject: Decodable {
    var results: [Title] = []
}

struct Title: Identifiable, Decodable, Hashable {
    var id : Int?
    var title: String?
    var name: String?
    var overview: String?
    var posterPath: String?
}
