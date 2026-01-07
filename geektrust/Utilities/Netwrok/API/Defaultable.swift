//
//  Defaultable.swift
//  geektrust
//
//  Created by bhikhu on 07/01/26.
//

import Foundation
protocol Defaultable {
    static var defaultValue: Self { get }
}
