//
//  UITableViewEx.swift
//  RandomUserTestProject
//
//  Created by Apple on 05/02/26.
//

import Foundation
import UIKit

extension UITableView {
    
    func dequeueCell<T: UITableViewCell>(ofType type: T.Type) -> T {
        guard let cell = dequeueReusableCell(withIdentifier: String(describing: T.self)) as? T else {
            fatalError("cell with identifier \(String(describing: T.self))")
        }
        return cell
    }
    
    func register<T: UITableViewCell>(nibWithCellClass name: T.Type, at bundleClass: AnyClass? = nil) {
        let identifier = String(describing: name)
        var bundle: Bundle?
        
        if let bundleName = bundleClass {
            bundle = Bundle(for: bundleName)
        }
        register(UINib(nibName: identifier, bundle: bundle), forCellReuseIdentifier: identifier)
    }
}
