//
//  User+CoreDataProperties.swift
//  IOSRandomUserTestProject
//
//  Created by Apple on 06/02/26.
//
//

import Foundation
import CoreData


extension User {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<User> {
        return NSFetchRequest<User>(entityName: "User")
    }

    @NSManaged public var email: String?
    @NSManaged public var id: UUID?
    @NSManaged public var name: String?
    @NSManaged public var password: String?
    @NSManaged public var friend: Set<UserFriend>?

}

// MARK: Generated accessors for friend
extension User {

    @objc(addFriendObject:)
    @NSManaged public func addToFriend(_ value: UserFriend)

    @objc(removeFriendObject:)
    @NSManaged public func removeFromFriend(_ value: UserFriend)

    @objc(addFriend:)
    @NSManaged public func addToFriend(_ values: Set<UserFriend>)

    @objc(removeFriend:)
    @NSManaged public func removeFromFriend(_ values: Set<UserFriend>)

}

extension User : Identifiable {

}
