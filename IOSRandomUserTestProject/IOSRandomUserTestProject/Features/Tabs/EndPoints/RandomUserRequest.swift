//
//  RandomUserRequest.swift
//  RandomUserTestProject
//
//  Created by Apple on 06/02/26.
//

import Foundation

class RandomUserRequest: APIRequest{
    
    typealias Response = UserListModel
    
    var baseURL: String { base_url}
    var path: String { "" }
    var method: HTTPSMethod { .GET }
    var query: [String : String]?
    var body: EncodableBody? { nil }
    
    init(page: Int){
        self.query = ["page" : "\(page)","results" : "\(10)","seed": "RandomUserApp"]
    }
}
