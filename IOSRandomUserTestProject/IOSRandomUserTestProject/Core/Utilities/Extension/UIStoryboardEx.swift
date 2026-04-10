//
//  UIStoryboardEx.swift
//  RandomUserTestProject
//
//  Created by Apple on 05/02/26.
//

import Foundation

import UIKit
 
enum StoryBoardType: String {
    case auth               = "Auth"
    case tabBar             = "TabBar"
    case tab                = "Tab"
}
 
protocol Storyboarded {
    static func instantiate(from storyboard: StoryBoardType) -> Self?
}

extension UIViewController {

    static func instantiate(from storyboard: StoryBoardType) -> Self? {
        let storyboard = UIStoryboard(name: storyboard.rawValue, bundle: nil)
        let identifier = String(describing: Self.self)

        guard let vc = storyboard.instantiateViewController(
            withIdentifier: identifier
        ) as? Self else {
            return nil
        }
        return vc
    }
}
