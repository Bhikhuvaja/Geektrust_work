//
//  CommonErroModel.swift
//  geektrust
//
//  Created by bhikhu on 07/01/26.
//


import Foundation

// MARK: - User Model
struct CommonErroModel: Codable, Defaultable {
    let error: String?
    let message: String?
    let code: String?
    let status: Int?
    let jobId: Int?

    static var defaultValue: CommonErroModel {
        return CommonErroModel(
            error: nil,
            message: nil,
            code: nil,
            status: nil,
            jobId: nil
        )
    }
}
