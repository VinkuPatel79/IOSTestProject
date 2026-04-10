//
//  RandomUserViewModel.swift
//  RandomUserTestProject
//
//  Created by Apple on 06/02/26.
//

import Foundation
import CoreData

protocol RandomUserService{
    func fetchRandomUser(page: Int) async throws -> UserListModel
}

final class RandomUserViewModel:RandomUserService{
    
    @Published var isLoading: Bool = false
    
    private let apiManager: APIManagerProtocol
    
    private let context = DataBaseHelper.shared.context
    
    init(apiManager: APIManagerProtocol = APIManager.shared) {
        self.apiManager = apiManager
    }
    
    func fetchRandomUser(page: Int)async throws -> UserListModel{
        isLoading = true; defer { self.isLoading = false }
        let userList = try await apiManager.send(RandomUserRequest(page: page))
        return userList
    }
    
    func fetchUserWithUUID() -> User?{
        guard let userId = AppUtility.getSavedUser()?.uId else { return nil }
        
        let request: NSFetchRequest<User> = User.fetchRequest()
        request.predicate = NSPredicate(format: "id == %@", userId as CVarArg)
        
        return try? context.fetch(request).first
    }
    
    func addToFriend(apiUser: UserModel,onSucess:(() -> Void)) {
        guard let user = fetchUserWithUUID() else { return }

        if let favorites = user.friend,
           favorites.contains(where: { $0.friendUUID == apiUser.login.uuid }) {
            return
        }

        let fav = UserFriend(context: context)
        fav.id = UUID()
        fav.friendUUID = apiUser.login.uuid
        fav.email = apiUser.email
        fav.name = "\(apiUser.name.first ?? "") \(apiUser.name.last ?? "")"
        fav.username = apiUser.login.username
        fav.imageUrl = apiUser.picture.medium

        fav.owner = user

        do {
            try context.save()
            onSucess()
            Toast.show(message: "Added to friends ", backgroundColor: .systemGreen)
        } catch {
            Toast.show(message: "Failed to add friends", backgroundColor: .red)
        }
    }

    func removeFriend(friendUUID: String,onSucess:(() -> Void)){
        guard let user = fetchUserWithUUID(),
              let favorites = user.friend,
              let fav = favorites.first(where: { $0.friendUUID == friendUUID }) else {
            return
        }

        context.delete(fav)
        
        do {
            try context.save()
            Toast.show(message: "Friend removed", backgroundColor: .systemGreen)
            onSucess()
        } catch {
            Toast.show(message: "Failed to remove favorite", backgroundColor: .systemGreen)
        }
    }
    
    func fetchFriends() -> [UserFriend] {
        guard let user = fetchUserWithUUID(),
              let favorites = user.friend else {
            return []
        }
        return Array(favorites)
    }
    
    func isFriend(friendUUID: String) -> Bool{
        let friendUUIDs = Set(self.fetchFriends().compactMap { $0.friendUUID } )
        return friendUUIDs.contains(friendUUID)
    }
}
