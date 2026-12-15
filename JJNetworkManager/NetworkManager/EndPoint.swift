//
//  EndPoint.swift
//  JJNetworkManager
//
//  Created by macbook on 09/12/26.
//

import Foundation

protocol EndPoint {
    var path :String{get}
    var baseURL : String{get}
    
    func makeURL()throws -> URL
}

extension EndPoint {
    
    //baseURL can be any EX: - PRODUCTION ,development ,firebase ,testing
    var baseURL : String {
      return  "https://dummyjson.com"
    }
    
    func makeURL()throws -> URL {
        guard var components = URLComponents(string: baseURL) else {throw NetworkError.invalidURL}
        components.path = path
        guard let url = components.url else {throw NetworkError.invalidURL}
        return url
    }

}

enum EndPoints : EndPoint {

    case getSingleProduct(Int)
    case getAllProduct
    
    var path : String {
        
        switch self {
        case .getSingleProduct(let id):
            return "/products/\(id)"
        case .getAllProduct:
            return "/products"
        }
    }
}
