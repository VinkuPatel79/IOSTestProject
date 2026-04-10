//
//  SignInVC.swift
//  RandomUserTestProject
//
//  Created by Apple on 05/02/26.
//

import UIKit

class SignInVC: UIViewController {
    
    @IBOutlet weak var tfEmail: UITextField?
    @IBOutlet weak var tfPassword: UITextField?
    
    private let authViewModel: AuthViewModel = AuthViewModel()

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
            Toast.show(message: "Please Enter Email", backgroundColor: .red)
            return false
        }else if (tfPassword?.text == ""){
            Toast.show(message: "Please Enter Password", backgroundColor: .red)
            return false
        }
        return true
    }
    
    @IBAction func tapSignIn(_ sender: UIButton){
        if setUpError(){
            if let user = authViewModel.fetchUser(email: tfEmail?.text ?? ""){
                if authViewModel.verifyPassword(input: self.tfPassword?.text ?? "", storedHash: user.password ?? ""){
                    print("login sucessfully")
                    let loginUser = LoginUserModel(userName: user.name ?? "", email: user.email ?? "", uId: user.id ?? UUID())
                    _ = AppUtility.saveUserInUserDefaults(loginModel: loginUser)
                    SceneDelegate.shared?.applicationRoot?.setTabHomeModuleAsRoot()
                }else{
                    Toast.show(message: "Incorrect password", backgroundColor: .red)
                }
            }else{
                Toast.show(message: "User does not exist", backgroundColor: .red)
            }
        }
    }
    
    @IBAction func tapSignUp(_ sender: UIButton){
        if let vc = SignUpVC.instantiate(from: .auth){
            navigationController?.pushViewController(vc, animated: true)
        }
    }
}
