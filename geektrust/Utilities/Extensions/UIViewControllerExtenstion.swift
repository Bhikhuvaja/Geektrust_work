//
//  UIViewControllerExtenstion.swift
//  geektrust
//
//  Created by bhikhu on 07/01/26.
//
import UIKit
import AVFoundation

extension UIViewController {
    /// push controller
    /// - Parameter controller: UIViewController
    func pushVC(controller: UIViewController, animated: Bool = true) {
        self.navigationController?.pushViewController(controller, animated: animated)

    }
}
