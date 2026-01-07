

import Moya
import SwiftUI
        

enum MyAPI {
    
    case getCategory(param: [String: Any])

}

extension MyAPI: TargetType {
    var baseURL: URL {
        guard let url = URL(string: "https://fakeapi.net/") else {
               fatalError("Invalid URL string")
           }
           return url
    }

    var path: String {
        switch self {
        case .getCategory:
            return "products"
        }
        
    }

    var method: Moya.Method {
        switch self {
        case .getCategory:
            return .get
        }
    }

    var task: Task {
        switch self {
      
        case .getCategory(param: let param):
            return .requestParameters(parameters: param, encoding: URLEncoding.default)

        }
    }
 
    //dev-static-token-123
    var headers: [String : String]? {
        return [
            "Content-Type": "application/json",
            "Accept": "application/json"
        ]
    }

    var sampleData: Data {
        return Data() // For testing
    }
}
