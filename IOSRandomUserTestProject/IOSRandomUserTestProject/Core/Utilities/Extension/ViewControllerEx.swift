//
//  ViewControllerEx.swift
//  RandomUserTestProject
//
//  Created by Apple on 05/02/26.
//

import Foundation
import UIKit

extension UIViewController{
    
    func showAlert(_ message: String = "",_ title: String = "") {
        let alert = UIAlertController(
            title: title,
            message: message,
            preferredStyle: .alert
        )
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
}
