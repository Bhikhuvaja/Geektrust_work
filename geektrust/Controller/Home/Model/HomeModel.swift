//
//  HomeModel.swift
//  geektrust
//
//  Created by bhikhu on 07/01/26.
//

import Foundation


struct ProductListResponse: Codable {
    let data: [Product]
    let pagination: Pagination
}

struct Product: Codable, Identifiable {
    let id: Int
    let title: String
    let price: Double
    let description: String
    let category: String
    let brand: String
    let stock: Int
    let image: String
    let specs: Specs
    let rating: Rating
}


struct Specs: Codable {
    let color: String?
    let weight: String?
    let storage: String?
    let battery: String?
    let waterproof: Bool?
    let screen: String?
    let ram: String?
    let capacity: String?
    let output: String?
    let connection: String?
}

struct Rating: Codable {
    let rate: Double
    let count: Int
}

struct Pagination: Codable {
    let page: Int
    let limit: Int
    let total: Int
}
