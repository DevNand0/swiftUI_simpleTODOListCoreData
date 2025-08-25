//
//  simpleTODOListApp.swift
//  simpleTODOList
//
//  Created by Pedro Iperti on 25/8/25.
//

import SwiftUI

@main
struct simpleTODOListApp: App {
    //let persistenceController = PersistenceController.shared
    
    let persistentContainer = CoreDataManager.shared.persistentContainer

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(\.managedObjectContext, persistentContainer.viewContext)
        }
    }
}
