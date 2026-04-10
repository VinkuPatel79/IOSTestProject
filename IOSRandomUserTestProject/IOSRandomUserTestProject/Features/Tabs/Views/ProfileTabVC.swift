//
//  ProfileVC.swift
//  RandomUserTestProject
//
//  Created by Apple on 06/02/26.
//

import UIKit

class ProfileTabVC: UIViewController {
    
    @IBOutlet weak var lblName: UILabel?
    
    @IBOutlet weak var tblFriendList: UITableView?
    
    @IBOutlet weak var lblNodata: UILabel?
    
    private var randomUserViewModel: RandomUserViewModel?
    private var friendUserList: [UserFriend]?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setUpUI()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        getData()
    }
    
    func setUpUI(){
        self.view.addGradient([
            UIColor(hex: "#FF00D3B8"),
            UIColor(hex: "#FF0D7471"),
            UIColor(hex: "#FF14454E"),
            UIColor(hex: "#FF1A152A"),
            UIColor(hex: "#FF191428"),
            UIColor(hex: "#FF171325"),
            UIColor(hex: "#FF0C0A13")
        ],  locations:[0.2, 0.26, 0.35, 0.59, 0.63, 0.67, 0.77], frame: self.view.bounds, startPoint:  CGPoint(x: 723.5 / 356, y: 863 / 731), endPoint: CGPoint(x: -292.5 / 356, y: -222.5 / 731))
        self.lblNodata?.isHidden = true
        self.randomUserViewModel = RandomUserViewModel()
        self.lblName?.text = "\(AppUtility.getSavedUser()?.userName ?? "")"
        setUpTableView()
        getData()
    }
    
    func setUpTableView(){
        self.tblFriendList?.register(nibWithCellClass: UserFriendTVC.self)
        self.tblFriendList?.delegate = self
        self.tblFriendList?.dataSource = self
    }
    
    func getData(){
        if let friendData = randomUserViewModel?.fetchFriends(){
            friendUserList = friendData
            self.tblFriendList?.reloadData()
        }
        self.lblNodata?.isHidden = (self.friendUserList?.count ?? 0) > 0
    }
    
    func removeFavorite(at indexPath: IndexPath) {
        guard indexPath.row < (friendUserList?.count ?? 0) else { return }
        if let userFriend = friendUserList?[indexPath.row]{
            randomUserViewModel?.removeFriend(friendUUID: userFriend.friendUUID ?? ""){
                friendUserList?.remove(at: indexPath.row)
                tblFriendList?.performBatchUpdates {
                    tblFriendList?.deleteRows(at: [indexPath], with: .automatic)
                }
            }
        }
        self.lblNodata?.isHidden = (self.friendUserList?.count ?? 0) > 0
    }
    
    @IBAction func tapLogout(_ sender: UIButton) {
        AppUtility.logout()
        SceneDelegate.shared?.applicationRoot?.setAuthanticationModuleAsRoot()
    }
    
}

extension ProfileTabVC:UITableViewDelegate,UITableViewDataSource{
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return self.friendUserList?.count ?? 0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueCell(ofType: UserFriendTVC.self)
        if let user = friendUserList?[indexPath.row]{
            cell.setUpData(userFriend: user)
        }
        cell.onDelete = { [weak self] user in
            guard let self = self else { return }
            if let user = user{
                if let index = self.friendUserList?.firstIndex(where: { $0.objectID == user.objectID }) {
                    self.removeFavorite(at: IndexPath(row: index, section: 0))
                }
            }
        }
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 80
    }

}
