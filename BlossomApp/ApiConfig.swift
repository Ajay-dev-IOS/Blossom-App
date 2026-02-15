//
//  ApiConfig.swift
//  BlossomApp
//
//  Created by Ajay teja on 05/02/26.
//

import Foundation

struct ApiConfig:Decodable {
    var TMDBbaseUrl: String?
    var APIKey: String?
    
    static let shared: ApiConfig? = {
        do {
           return try loadData()
        } catch let error as Errors{
            print(error.description)
            return nil
        }
         catch {
            print(error.localizedDescription)
            return nil
        }
    }()
    
    private static func loadData()throws -> ApiConfig {
        guard let url = Bundle.main.url(forResource: "ApiConfig", withExtension: "json") else {
            throw Errors.fileNotFound
        }
        do {
            let data = try Data(contentsOf: url)
            return  try JSONDecoder().decode(ApiConfig.self, from: data)
        } catch(let error) {
            throw Errors.dataLoadingFailed(err: error)
        }
    }
}
