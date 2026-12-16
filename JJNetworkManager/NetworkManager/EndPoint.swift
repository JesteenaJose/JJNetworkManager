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
    var  queryItems : [URLQueryItem]?{get}
    func makeURL()throws -> URL
}

extension EndPoint {
    
    //baseURL can be any EX: - PRODUCTION ,development ,firebase ,testing
    var baseURL : String {
      return  "https://dummyjson.com"
    }
    
    var queryItems : [URLQueryItem]? {
        return nil
    }
    
    func makeURL()throws -> URL {
        guard var components = URLComponents(string: baseURL) else {throw NetworkError.invalidURL}
        components.path = path
        if let queryItems {
            components.queryItems = queryItems
        }
        guard let url = components.url else {throw NetworkError.invalidURL}
        return url
    }

}

enum EndPoints : EndPoint {

    case getSingleProduct(Int)
    
    case getAllProduct
    
    //https://dummyjson.com/products/search?q=phone
    case searchProduct(String)
    
   //Limit and skip products , https://dummyjson.com/products?limit=10&skip=10&select=title,price'
    case limitAndSkipProducts([URLQueryItem])
    
    //Sort products,https://dummyjson.com/products?sortBy=title&order=asc
    case sortProducts([URLQueryItem])
    
    //Filter products by last modified date,https://dummyjson.com/products?modifiedAfter=2026-06-01T00:00:00Z&select=title,meta
    case filterProductsByLastModifiedDate([URLQueryItem])
    
    var path : String {
        
        switch self {
        case .getSingleProduct(let id):
            return "/products/\(id)"
        case .getAllProduct:
            return "/products"
        case .searchProduct(_):
            return "/products/search"
        case .limitAndSkipProducts,.sortProducts,.filterProductsByLastModifiedDate:
            return "/products"
      
        }
    }
    
    var queryItems: [URLQueryItem]? {
        
        switch self {
            
        case .getSingleProduct,.getAllProduct:
            return nil
            
        case .searchProduct(let queryValue):
            return [URLQueryItem(name: "q", value: queryValue)]
            
        case .limitAndSkipProducts(let query):
            return query
            
        case .sortProducts(let query):
            return query
            
        case .filterProductsByLastModifiedDate(let query):
            return query
            
            
        }
        
    }
}


 /*
 let single = EndPoints.getSingleProduct(7)
  single.path        -> "/products/7"
  single.queryItems  -> nil
  try single.makeURL() -> URL("https://api.example.com/products/7")
 */
