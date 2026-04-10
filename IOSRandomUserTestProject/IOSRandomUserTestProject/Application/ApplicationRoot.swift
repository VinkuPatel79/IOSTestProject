//
//  ApplicationRoot.swift
//  RandomUserTestProject
//
//  Created by Apple on 06/02/26.
//

import Foundation
import UIKit

final class ApplicationRoot {
    // MARK: - Properties
    let window: UIWindow
    private var navigationController: UINavigationController? = nil
    
    init(window: UIWindow) {
        self.window = window
        self.setUpAppearance()
    }
    
    private func setUpAppearance(){
        navigationController?.isNavigationBarHidden = true
        self.navigationController?.navigationBar.setBackgroundImage(UIImage(), for: UIBarMetrics.default)
        self.navigationController?.navigationBar.shadowImage = UIImage()
    }
    
    //MARK: - Start
    
    @MainActor
    func start(){
        window.rootViewController = navigationController
        window.makeKeyAndVisible()
        
        if let userData = AppUtility.getSavedUser(){
            setTabHomeModuleAsRoot()
        }else{
            setAuthanticationModuleAsRoot()
        }
    }
    
    func bootstrap(){
        navigationController?.isNavigationBarHidden = true
        //if toke {show tab} else {show authflow}
        self.setAuthanticationModuleAsRoot()
    }
    
    final func setTabHomeModuleAsRoot(){
        navigationController = nil
        if let controller = TabBarVC.instantiate(from: .tabBar){
            navigationController = UINavigationController(rootViewController: controller)
            navigationController?.isNavigationBarHidden = true
            self.window.rootViewController = navigationController
            self.window.makeKeyAndVisible()
        }
    }
    
    final func setAuthanticationModuleAsRoot() {
        navigationController = nil
        if let controller = SignInVC.instantiate(from: .auth){
            navigationController = UINavigationController(rootViewController: controller)
            navigationController?.isNavigationBarHidden = true
            self.window.rootViewController = navigationController
            self.window.makeKeyAndVisible()
        }
    }
    
}
