//
//  ViewController.swift
//  geektrust
//
//  Created by bhikhu on 31/12/25.
//

import UIKit

class HomeVC: UIViewController {

    @IBOutlet weak var tblView: UITableView!
    
    // MARK: Variable
    private lazy var homeVM: HomeVM = {
        return HomeVM()
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        configureOnViewDidLoad()
    }

    // MARK: - Private Methods
    private func configureOnViewDidLoad() {
        
        tblView.register(cellType: HomeCell.self)
        tblView.reloadData()
        getCategoryAPI()
    }
    func getCategoryAPI() {
        homeVM.getCategory(category: "electronics") { [weak self] success in
            guard let self else { return }
            if success {
                DispatchQueue.main.async {
                    self.tblView.reloadData()
                }
            }
        }
    }


}


// =====================================
// MARK: - UITableViewDataSource Methods
// =====================================
extension HomeVC: UITableViewDataSource , UITableViewDelegate {
    func tableView(_ tableView:  UITableView, numberOfRowsInSection section: Int) -> Int {
        return homeVM.arrData.count
    }
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let aCell: HomeCell = tblView.dequeueReusableCell(for: indexPath)
        aCell.cellConfig(model:  homeVM.arrData[indexPath.row])
        return aCell

    }
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let controller = HomeDetailsVC.instantiate()
        let data = homeVM.arrData[indexPath.row]
        controller.objData = data
        self.pushVC(controller: controller)
    }
    func scrollViewDidScroll(_ scrollView: UIScrollView) {
        let offsetY = scrollView.contentOffset.y
        let contentHeight = scrollView.contentSize.height
        let height = scrollView.frame.size.height

        if offsetY > contentHeight - height - 100 {
            homeVM.getCategory(category: "electronics", isLoadMore: true) { [weak self] success in
                guard let self else { return }
                if success {
                    DispatchQueue.main.async {
                        self.tblView.reloadData()
                    }
                }
            }
        }
    }


    
}
