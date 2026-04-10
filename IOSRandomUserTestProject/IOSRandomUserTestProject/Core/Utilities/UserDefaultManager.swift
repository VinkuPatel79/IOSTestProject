//
//  UserDefaultManager.swift
//  RandomUserTestProject
//
//  Created by Apple on 06/02/26.
//

import Foundation


extension UserDefaults {
    enum DefaultKeys: String {
        case USEROBJECT
    }
    
    subscript(key: DefaultKeys) -> Any? {
        get {
            return object(forKey: key.rawValue) as Any?
        }
        set {
            set(newValue, forKey: key.rawValue)
            synchronize()
        }
    }
    
    public static func contains(key: String) -> Bool {
        return self.standard.contains(key: key)
    }
    
    public func contains(key: String) -> Bool {
        return self.dictionaryRepresentation().keys.contains(key)
    }
    
    public func reset() {
        for key in Array(UserDefaults.standard.dictionaryRepresentation().keys) {
            UserDefaults.standard.removeObject(forKey: key)
        }
        synchronize()
    }
}
