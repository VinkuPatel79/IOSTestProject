//
//  DataBaseHelper.swift
//  RandomUserTestProject
//
//  Created by Apple on 05/02/26.
//

import Foundation
import CoreData

class DataBaseHelper{
    
    static let shared = DataBaseHelper()
    
    lazy var container: NSPersistentContainer = {
        let container = NSPersistentContainer(name: "IOSRandomUserTestProject")
        container.loadPersistentStores { _, error in
            if let error = error {
                fatalError("Core Data error: \(error)")
            }
        }
        return container
    }()
    
    var context: NSManagedObjectContext {
        container.viewContext
    }
    
    func saveContext() {
        if context.hasChanges {
            try? context.save()
        }
    }
}
