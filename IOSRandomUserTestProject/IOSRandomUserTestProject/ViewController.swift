//
//  ViewController.swift
//  IOSRandomUserTestProject
//
//  Created by Apple on 06/02/26.
//

import UIKit

class ViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()

        self.view.addGradient([
            UIColor(hex: "#FF00D3B8"),
            UIColor(hex: "#FF0D7471"),
            UIColor(hex: "#FF14454E"),
            UIColor(hex: "#FF1A152A"),
            UIColor(hex: "#FF191428"),
            UIColor(hex: "#FF171325"),
            UIColor(hex: "#FF0C0A13")
        ],  locations:[0.2, 0.26, 0.35, 0.59, 0.63, 0.67, 0.77], frame: self.view.bounds, startPoint:  CGPoint(x: 723.5 / 356, y: 863 / 731), endPoint: CGPoint(x: -292.5 / 356, y: -222.5 / 731))
    }
    

    /*
    // MARK: - Navigation

    // In a storyboard-based application, you will often want to do a little preparation before navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        // Get the new view controller using segue.destination.
        // Pass the selected object to the new view controller.
    }
    */

}
