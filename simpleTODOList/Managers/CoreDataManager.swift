//
//  CoreDataManager.swift
//  simpleTODOList
//
//  Created by Pedro Iperti on 25/8/25.
//

import Foundation
import CoreData


class CoreDataManager {
    let persistentContainer: NSPersistentContainer
    static let shared: CoreDataManager = CoreDataManager()
    
    private init() {
        persistentContainer = NSPersistentContainer(name:"simpleTODOList")
        persistentContainer.loadPersistentStores{ description, error in
            if let error = error {
                fatalError("Loading of persistent stores failed with CORE DATA ERROR: \(error)")
            }
            
        }
    }
}
