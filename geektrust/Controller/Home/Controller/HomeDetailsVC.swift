//
//  HomeDetailsVC.swift
//  geektrust
//
//  Created by bhikhu on 07/01/26.
//

import UIKit

class HomeDetailsVC: UIViewController , StoryboardSceneBased{

    @IBOutlet weak var tblView: UITableView!

    /// Storyboard variable
    static let sceneStoryboard = UIStoryboard(name: StoryboardName.home.rawValue, bundle: nil)

    var objData: Product?

    override func viewDidLoad() {
        super.viewDidLoad()
        configureOnViewDidLoad()
    }
    
    // MARK: - Private Methods
    private func configureOnViewDidLoad() {
        tblView.register(cellType: HomeCell.self)
        tblView.reloadData()
        
    }
}

// =====================================
// MARK: - UITableViewDataSource Methods
// =====================================
extension HomeDetailsVC: UITableViewDataSource , UITableViewDelegate {
    func tableView(_ tableView:  UITableView, numberOfRowsInSection section: Int) -> Int {
        return 1
    }
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let aCell: HomeCell = tblView.dequeueReusableCell(for: indexPath)
        if let  data = objData {
            aCell.cellConfig(model:  data)
        }
        return aCell

    }
  
}
