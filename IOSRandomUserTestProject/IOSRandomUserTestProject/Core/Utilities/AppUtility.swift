//
//  AppUtility.swift
//  RandomUserTestProject
//
//  Created by Apple on 06/02/26.
//

import Foundation
import UIKit

class AppUtility : NSObject {
    
    class func isValidEmail(str: String) -> Bool {
        let emailRegEx = "[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,64}"
        let emailTest = NSPredicate(format: "SELF MATCHES %@", emailRegEx)
        return emailTest.evaluate(with: str)
    }
    
    class func getSavedUser() -> LoginUserModel? {
        do {
            let decoder = JSONDecoder()
            if let data = USER_DEFAULT[UserDefaults.DefaultKeys.USEROBJECT] {
                let decodableData = try decoder.decode(LoginUserModel.self, from: data as! Data)
                return decodableData
            }
        } catch  {
            print("Serialization issue: \(error.localizedDescription)")
        }
        return nil
    }
    
    class func saveUserInUserDefaults(loginModel: LoginUserModel) -> Bool {
        do {
            let encoder = JSONEncoder()
            let data = try encoder.encode(loginModel)
            USER_DEFAULT[UserDefaults.DefaultKeys.USEROBJECT] = data
            //set(data, forKey: Key.USER)
            return true
        } catch  {
            print("Serialization issue: \(error.localizedDescription)")
            return false
        }
    }
    
    class func logout() {
        do {
            USER_DEFAULT.reset()
        }
    }
    
    static func topViewController(
        base: UIViewController? = UIApplication.shared
            .connectedScenes
            .compactMap { ($0 as? UIWindowScene)?.keyWindow }
            .first?.rootViewController) -> UIViewController? {
         if let nav = base as? UINavigationController {
              return topViewController(base: nav.visibleViewController)
          }
          
          if let tab = base as? UITabBarController {
              return topViewController(base: tab.selectedViewController)
          }
          
          if let presented = base?.presentedViewController {
              return topViewController(base: presented)
          }
          
          return base
      }
}
