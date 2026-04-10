//
//  UserListTVC.swift
//  RandomUserTestProject
//
//  Created by Apple on 06/02/26.
//

import UIKit

class UserListTVC: UITableViewCell {
    
    @IBOutlet weak var imgUser: UIImageView!
    
    @IBOutlet weak var lblUserName: UILabel?
    
    @IBOutlet weak var lblName: UILabel?
    
    @IBOutlet weak var lblEmail: UILabel?
    
    @IBOutlet weak var btnFav: UIButton?
    
    var user: UserModel?
    private var randomUserViewModel = RandomUserViewModel()
    
    override func awakeFromNib() {
        super.awakeFromNib()
        
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
    }
    
    func setUpData(user: UserModel){
        self.user = user
        self.lblUserName?.text = self.user?.login.username
        self.lblEmail?.text = self.user?.email
        self.lblName?.text = "\(self.user?.name.first ?? "") \(self.user?.name.last ?? "")"
        self.imgUser.loadImage(
            from: user.picture.medium,
            placeholder: UIImage(systemName: "person.crop.circle")
        )

        self.setUpButton(isFriend: self.user?.isFriend ?? false)
    }
    
    func setUpButton(isFriend: Bool){
        let img = isFriend ? UIImage(systemName: "heart.fill") : UIImage(systemName: "heart")
        self.btnFav?.setImage(img, for: .normal)
        self.btnFav?.tintColor = isFriend ? .red : .white
    }
    
    @IBAction func tapFav(_ sender: UIButton) {
        if let user = user{
            if user.isFriend {
                self.randomUserViewModel.removeFriend(friendUUID: user.login.uuid) {
                    self.setUpButton(isFriend: false)
                    self.user?.isFriend = false
                }
            }else{
                self.randomUserViewModel.addToFriend(apiUser: user) {
                    self.setUpButton(isFriend: true)
                    self.user?.isFriend = true
                }
            }
        }
    }
    
}
