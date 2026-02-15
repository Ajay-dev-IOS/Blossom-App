//
//  BlossomAppApp.swift
//  BlossomApp
//
//  Created by Ajay teja on 04/02/26.
//

import SwiftUI
internal import CoreData

@main
struct BlossomAppApp: App {
    let persistantContainer = PersistantController.shared
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(\.managedObjectContext, persistantContainer.container.viewContext)
        }
    }
}
