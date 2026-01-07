//
//  UIKit+Extensions.swift
//  geektrust
//
//  Created by bhikhu on 07/01/26.
//

import Kingfisher
import UIKit

extension UIImageView {

    /// - Util function to add image with caching
    func setImageUsingKF(string: String, placeholder: UIImage = UIImage(named: "no_image")!) {
        self.contentMode = .scaleAspectFill
        self.kf.indicatorType = .activity
        guard let aURL = URL(string:  string) else { return }
        self.kf.setImage(with: aURL, placeholder: placeholder, options: [.scaleFactor(UIScreen.main.scale),
                                                                              .transition(.fade(1)),
                                                                              .cacheOriginalImage]) {  result in
                                                                                switch result {
                                                                                case .success(let value):
                                                                                    self.image = value.image
                                                                                //   print("Task done for: \(value.source.url?.absoluteString ?? "")")
                                                                                case .failure(let error):
                                                                                    print("Job failed: \(error.localizedDescription)")
                                                                                }
        }
    }
    
}
