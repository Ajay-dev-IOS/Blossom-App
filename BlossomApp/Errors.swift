//
//  Errors.swift
//  BlossomApp
//
//  Created by Ajay teja on 05/02/26.
//

import Foundation

enum Errors: Error, LocalizedError {
    case fileNotFound
    case dataLoadingFailed(err: Error)
    case decodngFailed(err:Error)
    
    var description: String? {
        switch self {
            case .fileNotFound:
                return "API configiration file not found"
            case .dataLoadingFailed(err: let err):
                return "API data not Loaded\(err.localizedDescription)"
            case .decodngFailed(err: let err):
                return "API failed to decode\(err.localizedDescription)"
        }
        
    }
}

enum NetWorkErrors: Error, LocalizedError {
    case badURLResponse(err: Error)
    case missingConfig
    case urlBuildFailed
    
    var description: String {
        switch self {
            
        case .badURLResponse(err: let err):
            return "badUrl response\(err)"
        case .missingConfig:
            return "missingConfig"
        case .urlBuildFailed:
            return "urlBuildFailed"
        }
    }
}
