//
//  UserResponseModel.swift
//  RandomUserTestProject
//
//  Created by Apple on 06/02/26.
//

import Foundation

struct UserListModel: Decodable{
    var results: [UserModel]
    let info: InfoModel
    
    enum CodingKeys: String,CodingKey{
        case results,info
    }
}

struct UserModel: Decodable{
    let gender:String
    let name: NameModel
    let location: LocationModel?
    let email: String
    let login: LoginResponseModel
    let dob: DobRegisteredModel
    let registered: DobRegisteredModel
    let phone: String
    let cell: String
    let id: IDModel?
    let picture: PictureModel
    let nat: String
    
    var isFriend: Bool = false
    
    enum CodingKeys: String,CodingKey{
        case gender,name,location,email,login,dob,registered,phone,cell,id,picture,nat
    }
}

struct InfoModel:Decodable{
    let seed: String
    let results: Double
    let page: Double
    let version:String
}

struct NameModel: Decodable{
    let title: String?
    let first: String?
    let last: String?
}

struct LocationModel: Decodable{
    
    let city: String
    let state: String
    let country: String
}

struct LoginResponseModel: Decodable{
    let uuid: String
    let username: String
}

struct DobRegisteredModel: Decodable{
    let date: String
    let age: Int
}

struct IDModel:Decodable{
    let name: String?
    let value: String?
}

struct PictureModel:Decodable{
    let large: String
    let medium: String
    let thumbnail: String
}
 
