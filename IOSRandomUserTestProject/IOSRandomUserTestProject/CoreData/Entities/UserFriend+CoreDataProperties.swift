//
//  UserFriend+CoreDataProperties.swift
//  IOSRandomUserTestProject
//
//  Created by Apple on 06/02/26.
//
//

import Foundation
import CoreData


extension UserFriend {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<UserFriend> {
        return NSFetchRequest<UserFriend>(entityName: "UserFriend")
    }

    @NSManaged public var email: String?
    @NSManaged public var friendUUID: String?
    @NSManaged public var id: UUID?
    @NSManaged public var imageUrl: String?
    @NSManaged public var name: String?
    @NSManaged public var username: String?
    @NSManaged public var owner: User?

}

extension UserFriend : Identifiable {

}
