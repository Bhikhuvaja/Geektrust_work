//
//  Network.swift
//  Cast2025
//
//  Created by bhikhu on 11/05/25.
//

import Foundation
import Moya
import SVProgressHUD

class NetworkManager {
    
    private static let provider = MoyaProvider<MyAPI>()

    @discardableResult
    static  func request<T: Decodable>(
        target: MyAPI,
        model: T.Type,
        isShowLoader: Bool = true,
        completion: @escaping (T?) -> Void
    ) -> Cancellable? {
        
        print("==== URL ===== \(target.baseURL)")
        print("==== PATH ==== \(target.path)")
        print("==== METHOD ==== \(target.method.rawValue)")
        print("==== HEADER ==== \(target.headers ?? [:])")
        print("==== PARAMETER ==== \(target.task)")

        if !Connectivity.shared.isConnected {
            AlertMesage.show(.error, message: Localizable.info.noInternetConnetedTitle)
            completion(nil)
            return nil
        }

        if isShowLoader {
            DispatchQueue.main.async { ProgressHUD.show() }
        }

        let request = provider.request(target) { result in

            DispatchQueue.main.async { ProgressHUD.hide() }

            switch result {
            case .success(let response):
                
                debugPrint(String(data: response.data, encoding: String.Encoding.utf8) ?? "")
                
                switch response.statusCode {

                case 200...300:
                    let model = decodeSafely(T.self, data: response.data)
                    completion(model)

                case 400, 402...500:
                    showErrorToast(from: response.data)
                    completion(nil)

                case 401:
                    showErrorToast(from: response.data)
                    completion(nil)

                default:
                    AlertMesage.show(.error, message: Localizable.info.serverError)
                    completion(nil)
                }

            case .failure:
                AlertMesage.show(.error, message: Localizable.info.serverError)
                completion(nil)
            }
        }

        return request
    }

    // MARK: - Decode Safely With Fallback
    private static func decodeSafely<T: Decodable>(_ type: T.Type, data: Data) -> T? {
        if let jsonString = String(data: data, encoding: .utf8) {
            print("📦 Raw JSON response:\n\(jsonString)")

            if jsonString.trimmingCharacters(in: .whitespacesAndNewlines) == "null" {
                return (T.self as? Defaultable.Type)?.defaultValue as? T
            }

            if let model = try? JSONDecoder().decode(T.self, from: data) {
                return model
            }

            if let empty = try? JSONDecoder().decode(T.self, from: "{}".data(using: .utf8)!) {
                return empty
            }

            return (T.self as? Defaultable.Type)?.defaultValue as? T
        }

        return (T.self as? Defaultable.Type)?.defaultValue as? T
    }

    // MARK: - Error Parser
    private static func showErrorToast(from data: Data) {
        if let jsonString = String(data: data, encoding: .utf8) {
            print("📦 Raw JSON error:\n\(jsonString)")
            if let objModel = jsonString.parse(to: CommonErroModel.self),
               let message = objModel.error {
                //CommonToast.shared.show(message: message, type: .failed)
                AlertMesage.show(.error, message: message)

            } else {
                AlertMesage.show(.error, message: Localizable.info.serverError)

            }
        }
    }
}
