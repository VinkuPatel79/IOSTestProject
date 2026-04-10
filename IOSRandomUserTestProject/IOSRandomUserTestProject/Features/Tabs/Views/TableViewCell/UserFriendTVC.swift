//
//  UserFriendTVC.swift
//  IOSRandomUserTestProject
//
//  Created by Apple on 06/02/26.
//

import UIKit

class UserFriendTVC: UITableViewCell {
    
    @IBOutlet weak var imgUser: UIImageView!
    
    @IBOutlet weak var lblUserName: UILabel?
    
    @IBOutlet weak var lblName: UILabel?
    
    @IBOutlet weak var lblEmail: UILabel?
    
    @IBOutlet weak var btnFav: UIButton?
    
    var userFriend: UserFriend?
    
    var onDelete: ((UserFriend?) -> Void)?

    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    func setUpData(userFriend: UserFriend){
        self.lblUserName?.text = userFriend.username
        self.lblEmail?.text = userFriend.email
        self.lblName?.text = userFriend.name
        self.userFriend = userFriend
        self.imgUser.loadImage(
            from: userFriend.imageUrl ?? "",
            placeholder: UIImage(systemName: "person.crop.circle")
        )
    }
    
    @IBAction func tapDelete(_ sender: UIButton) {
        if onDelete != nil{
            self.onDelete!(self.userFriend ?? nil)
        }
        
    }
}
