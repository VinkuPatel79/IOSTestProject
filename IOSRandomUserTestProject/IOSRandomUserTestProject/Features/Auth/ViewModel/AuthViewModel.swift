//
//  UserRepository.swift
//  RandomUserTestProject
//
//  Created by Apple on 05/02/26.
//

import Foundation
import CoreData

final class AuthViewModel {

    private let context = DataBaseHelper.shared.context

    func createUser(name: String, email: String, password: String) {
        if isUserExists(email: email) {
            Toast.show(message: "User already exists", backgroundColor: .red)
            return
        }
        let user = User(context: context)
        user.id = UUID()
        user.name = name
        user.email = email
        user.password = password.sha256()
        DataBaseHelper.shared.saveContext()
        Toast.show(message: "Signup successfully", backgroundColor: .systemGreen)
    }

    func fetchUser(email: String) -> User? {
        let request: NSFetchRequest<User> = User.fetchRequest()
        request.predicate = NSPredicate(format: "email == %@", email)
        do{
            return try context.fetch(request).first
        }catch{
            Toast.show(message: "Signup successfully", backgroundColor: .red)
            return nil
        }
        
    }
    
    func isUserExists(email: String) -> Bool {
        let request = User.fetchRequest()
        request.predicate = NSPredicate(format: "email == %@", email)
        
        let count = (try? context.count(for: request)) ?? 0
        return count > 0
    }
    
    func verifyPassword(input: String, storedHash: String) -> Bool {
        return input.sha256() == storedHash
    }
        
}
