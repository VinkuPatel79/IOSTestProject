//
//  SignUpVC.swift
//  RandomUserTestProject
//
//  Created by Apple on 05/02/26.
//

import Foundation
import UIKit

class SignUpVC: UIViewController {
    
    @IBOutlet weak var tfEmail: UITextField?
    @IBOutlet weak var tfName: UITextField?
    @IBOutlet weak var tfPassword: UITextField?
    
    let authViewModel: AuthViewModel = AuthViewModel()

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
        setupUI()
    }
    
    
    func setupUI(){
        tfEmail?.attributedPlaceholder = NSAttributedString(
            string: "Email",
            attributes: [
                .foregroundColor: UIColor.secondarySystemGroupedBackground,
                .font: UIFont.systemFont(ofSize: 14, weight: .medium)
            ]
        )
        tfName?.attributedPlaceholder = NSAttributedString(
            string: "Name",
            attributes: [
                .foregroundColor: UIColor.secondarySystemGroupedBackground,
                .font: UIFont.systemFont(ofSize: 14, weight: .medium)
            ]
        )
        
        tfPassword?.attributedPlaceholder = NSAttributedString(
            string: "Password",
            attributes: [
                .foregroundColor: UIColor.secondarySystemGroupedBackground,
                .font: UIFont.systemFont(ofSize: 14, weight: .medium)
            ]
        )
    }
    
    func setUpError() -> Bool{
        if (tfEmail?.text == ""){
            Toast.show(message:"Please Enter Email", backgroundColor: .red)
            return false
        }else if (tfName?.text == ""){
            Toast.show(message:"Please Enter Name", backgroundColor: .red)
            return false
        }else if (tfPassword?.text == ""){
            Toast.show(message: "Please Enter Password", backgroundColor: .red)
            return false
        }
        return true
    }
    
    @IBAction func tapSignUp(_ sender: UIButton){
        if setUpError(){
            if !authViewModel.isUserExists(email: self.tfEmail?.text ?? ""){
                let _ = authViewModel.createUser(
                    name: tfName?.text ?? "",
                    email: tfEmail?.text ?? "",
                    password: tfPassword?.text ?? ""
                    )
                navigationController?.popViewController(animated: true)
//                self.tfName?.text = ""
//                self.tfEmail?.text = ""
//                self.tfPassword?.text = ""
            }else{
                Toast.show(message: "User already exists", backgroundColor: .red)
            }
        }
    }
    
    @IBAction func tapBack(_ sender: UIButton){
        navigationController?.popViewController(animated: true)
    }

}


