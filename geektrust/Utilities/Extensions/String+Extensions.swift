//
//  String+Extensions.swift
//  geektrust
//
//  Created by bhikhu on 07/01/26.
//
import Foundation

extension String {
 
    func parse<D>(to type: D.Type) -> D? where D: Decodable {
        guard let data = self.data(using: .utf8) else {
            print("Error: Unable to convert string to data")
            return nil
        }
        
        let decoder = JSONDecoder()
        
        do {
            let object = try decoder.decode(type, from: data)
            return object
        } catch {
            print("Error decoding JSON: \(String(describing: error))")
            
            return nil
        }
    }
}


