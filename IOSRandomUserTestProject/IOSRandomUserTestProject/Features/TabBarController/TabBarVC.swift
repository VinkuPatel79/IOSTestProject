//
//  TabBarVC.swift
//  SimplX-iOS
//
//  Created by rushkar on 10/11/25.
//

import UIKit

class TabBarVC: UITabBarController, Storyboarded {
    
    //MARK: - Variable
    
    private var viewImages: UIView? = nil
    private var viewTitle: UIView? = nil
    private var lblTitle: UILabel? = nil
    
    var viewControllersArray : [UIViewController] = []
    
    //MARK: - View LifeCycles
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
    }

}

extension TabBarVC{
    
    //MARK: - Private functions
    
    func setupUI(){
    
        self.delegate = self
        
        tabBar.backgroundColor = .clear
        tabBar.barStyle = .default
        tabBar.itemPositioning = .fill
        tabBar.tintColor = .black
        tabBar.barTintColor = .black
        tabBar.layer.maskedCorners = [.layerMinXMinYCorner,.layerMaxXMinYCorner]
        tabBar.layer.cornerRadius = 26
        
        if let homeVC = HomeTabVC.instantiate(from: .tab){
            let imghome = UIImage(named: "ic_home") ?? UIImage()
            imghome.withTintColor(.white)
            homeVC.tabBarItem = UITabBarItem(title: "", image: imghome, tag: 0)
            let navVc = createNavController(for: homeVC)
            viewControllersArray.append(navVc)
        }
        
        if let profileVC = ProfileTabVC.instantiate(from: .tab){
            let imgProfile = UIImage(named: "ic_profile") ?? UIImage()
            imgProfile.withTintColor(.white)
            profileVC.tabBarItem = UITabBarItem(title: "", image: imgProfile, tag: 1)
            let navVc = createNavController(for: profileVC)
            viewControllersArray.append(navVc)
        }
        self.viewControllers = viewControllersArray
        self.setupBlurForTabBar()
    }
    
    private func setupBlurForTabBar() {
        // Create the blur effect
        let blurEffect = UIBlurEffect(style: .light) // You can try .systemMaterial if needed
        let blurView = UIVisualEffectView(effect: blurEffect)
        blurView.frame = tabBar.bounds
        blurView.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        
        // Add a gray tint with opacity over the blur
        let tintView = UIView(frame: tabBar.bounds)
        tintView.backgroundColor = UIColor.lightGray.withAlphaComponent(0.1) // Adjust opacity here
        tintView.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        
        // Clean up default tab bar background
        tabBar.backgroundImage = UIImage()
        tabBar.shadowImage = UIImage()
        tabBar.isTranslucent = true
        
        // Insert views
        tabBar.insertSubview(blurView, at: 0)
        tabBar.insertSubview(tintView, aboveSubview: blurView)
        
        //        if #available(iOS 15.0, *) {
        //           let appearance = UITabBarAppearance()
        //           appearance.backgroundEffect = UIBlurEffect(style: .dark)
        //           tabBar.scrollEdgeAppearance = appearance
        //        }
        
        //        var image = UIImage()
        //        tabBar.backgroundImage = image
        //        tabBar.shadowImage = image
        //        let frost = UIVisualEffectView(effect: UIBlurEffect(style: .light))
        //        frost.frame = self.tabBar.bounds
        //        self.tabBar.insertSubview(frost, at: 0)
        //
        //        let appearance = UITabBarAppearance()
        //        appearance.backgroundEffect = UIBlurEffect(style: .regular)
        //        appearance.backgroundColor = UIColor(type: .app_bg_Blue).withAlphaComponent(0.3)
        ////        appearance.backgroundImage = nil
        ////        tabBar.backgroundColor = .black
        //        tabBar.isTranslucent = false
        //        tabBar.standardAppearance = appearance
    }
    
    fileprivate func createNavController(for rootViewController: UIViewController) -> UIViewController {
        let navController = UINavigationController(rootViewController: rootViewController)
        navController.interactivePopGestureRecognizer?.isEnabled = false
        navController.interactivePopGestureRecognizer?.delegate = self
        return navController
    }
}

//MARK: - UITabBarControllerDelegate

extension TabBarVC : UITabBarControllerDelegate{
    
    func tabBarController(_ tabBarController: UITabBarController, shouldSelect viewController: UIViewController) -> Bool {
        return true
    }
    
}

//MARK: - UIGestureRecognizerDelegate

extension TabBarVC : UIGestureRecognizerDelegate {
    func gestureRecognizer(_ gestureRecognizer: UIGestureRecognizer, shouldBeRequiredToFailBy otherGestureRecognizer: UIGestureRecognizer) -> Bool {
        return false
    }
    
}
