//
//  StringEx.swift
//  RandomUserTestProject
//
//  Created by Apple on 06/02/26.
//

import Foundation
import CryptoKit

//MARK: Encrypt
extension String {
    func sha256() -> String {
        let data = Data(self.utf8)
        let hashed = SHA256.hash(data: data)
        return hashed.map { String(format: "%02x", $0) }.joined()
    }
}


