//
//  UIViewEx.swift
//  RandomUserTestProject
//
//  Created by Apple on 06/02/26.
//

import Foundation
import UIKit

extension UIView{
    
    func addGradient(_ colors: [UIColor], locations: [NSNumber], frame: CGRect = .zero, startPoint : CGPoint, endPoint : CGPoint) {

        let gradientLayer = CAGradientLayer()
        
        gradientLayer.colors = colors.map{ $0.cgColor }
        gradientLayer.locations = locations
        
        gradientLayer.startPoint = startPoint
        gradientLayer.endPoint = endPoint
        
        gradientLayer.frame = frame
        
        layer.insertSublayer(gradientLayer, at: 0)
        
       }
 
}
