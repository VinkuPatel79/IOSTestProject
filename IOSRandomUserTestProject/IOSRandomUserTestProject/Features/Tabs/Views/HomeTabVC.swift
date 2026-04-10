//
//  HomeVC.swift
//  RandomUserTestProject
//
//  Created by Apple on 06/02/26.
//

import UIKit

class HomeTabVC: UIViewController {
    
    @IBOutlet weak var tblUserList: UITableView?
    @IBOutlet weak var lblNodata: UILabel?
    
    private var randomUserViewModel: RandomUserViewModel?
    private var userList: UserListModel?
    private let progressView: UIProgressView = UIProgressView()
    
    var currentResult = 0
    var reloadNext = true
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setUpUI()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        reloadNext = true
        currentResult = 0
        self.userList = nil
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
        
        self.view.addSubview(self.progressView)
        self.progressView.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            self.progressView.centerXAnchor.constraint(equalTo: self.view.centerXAnchor),
            self.progressView.centerYAnchor.constraint(equalTo: self.view.centerYAnchor),
        ])
        self.progressView.isHidden = true
        
        setUpTableView()
        setUpData()
        
    }
    
    func setUpData(){
        self.randomUserViewModel = RandomUserViewModel()
        getData()
    }
    
    func getData(){
        if reloadNext{
            print(currentResult)
            currentResult += 1
            Task{
                await fetchUserListData(page: currentResult)
            }
        }
    }
    
    @MainActor
    func fetchUserListData(page: Int) async{
        self.progressView.isHidden = false
        defer{
            self.progressView.isHidden = true
        }
        do{
            if let userData = try await self.randomUserViewModel?.fetchRandomUser(page: page){
                if userData.results.count > 0{
                    var userListData = userData
                    for index in userListData.results.indices {
                        userListData.results[index].isFriend =
                        randomUserViewModel?.isFriend(
                            friendUUID: userListData.results[index].login.uuid
                        ) ?? false
                    }
                    if self.userList == nil{
                        self.userList = userListData
                    }else{
                        self.userList?.results.append(contentsOf: userListData.results)
                    }
                    self.tblUserList?.reloadData()
                    self.lblNodata?.isHidden = (self.userList?.results.count ?? 0) > 0
                    
                }else{
                    reloadNext = false
                }
            }else{
                reloadNext = false
            }
        }catch{
            Toast.show(message: "Failed to fetch user list", backgroundColor: .red)
        }
    }
    
    func setUpTableView(){
        self.tblUserList?.register(nibWithCellClass: UserListTVC.self)
        self.tblUserList?.delegate = self
        self.tblUserList?.dataSource = self
    }
    
}

extension HomeTabVC:UITableViewDelegate,UITableViewDataSource{
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return self.userList?.results.count ?? 0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueCell(ofType: UserListTVC.self)
        if let user = userList?.results[indexPath.row]{
            cell.setUpData(user: user)
        }
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 80
    }
    
    func tableView(_ tableView: UITableView, willDisplay cell: UITableViewCell, forRowAt indexPath: IndexPath) {
        if indexPath.row == (self.userList?.results.count ?? 0) - 3 {
            getData()
        }
    }
    
}
