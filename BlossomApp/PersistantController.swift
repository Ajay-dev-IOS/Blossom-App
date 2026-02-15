//
//  PersistantController.swift
//  BlossomApp
//
//  Created by Ajay teja on 15/02/26.
//

internal import CoreData

class PersistantController {
    static let shared = PersistantController()
    let container: NSPersistentContainer
    init() {
        self.container = NSPersistentContainer(name: "MoviesModel")
        container.loadPersistentStores { _, error in
            if let error = error {
                fatalError("core data failed")
            }
        }
    }
}
