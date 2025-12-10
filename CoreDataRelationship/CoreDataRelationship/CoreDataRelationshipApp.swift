//
//  CoreDataRelationshipApp.swift
//  CoreDataRelationship
//
//  Created by Orangebits iOS User on 05/12/25.
//

import SwiftUI

@main
struct CoreDataRelationshipApp: App {
    let persistenceController = PersistenceController.shared

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(\.managedObjectContext, persistenceController.container.viewContext)
        }
    }
}
