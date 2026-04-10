//
//  Toast.swift
//  IOSRandomUserTestProject
//
//  Created by Apple on 06/02/26.
//

import Foundation
import UIKit

final class Toast {
    
    static func show(
        message: String,
        backgroundColor: UIColor = .black,
        textColor: UIColor = .white
    ) {
        
        guard let vc = AppUtility.topViewController(),
              let view = vc.view else { return }
        
        let toastView = UIView()
        toastView.backgroundColor = backgroundColor
        toastView.alpha = 0
        toastView.layer.cornerRadius = 10
        toastView.clipsToBounds = true
        
        let label = UILabel()
        label.text = message
        label.textColor = textColor
        label.textAlignment = .center
        label.numberOfLines = 0
        label.font = .systemFont(ofSize: 14, weight: .medium)
        
        toastView.addSubview(label)
        view.addSubview(toastView)
        
        toastView.translatesAutoresizingMaskIntoConstraints = false
        label.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            toastView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 12),
            toastView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            toastView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            
            label.topAnchor.constraint(equalTo: toastView.topAnchor, constant: 12),
            label.bottomAnchor.constraint(equalTo: toastView.bottomAnchor, constant: -12),
            label.leadingAnchor.constraint(equalTo: toastView.leadingAnchor, constant: 12),
            label.trailingAnchor.constraint(equalTo: toastView.trailingAnchor, constant: -12)
        ])
        
        UIView.animate(withDuration: 0.3) {
            toastView.alpha = 1
        }
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
            UIView.animate(withDuration: 0.3, animations: {
                toastView.alpha = 0
            }) { _ in
                toastView.removeFromSuperview()
            }
        }
    }
}
