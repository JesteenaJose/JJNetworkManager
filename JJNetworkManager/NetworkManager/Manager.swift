//
//  Manager.swift
//  JJNetworkManager
//
//  Created by macbook on 09/12/26.
//

import Foundation

//final -can't SubClass

//Singelton - it ensure that one shared instance throught out the app life cycle
final class Manager {
    
    //one shared instance
    static  let shared = Manager()
    
    //ensure
    private init(){}
    
    func getData() async -> Product{
        
        var product :Product = Product(id: 0, title: "No product found", description: "No data")
        
        let urlString = "https://dummyjson.com/products/1"
        guard  let url =  URL(string: urlString) else { return product}
        
        
        do {
            //here await is used for  url
            let (data,_) =   try await URLSession.shared.data(from: url)
            // print(String(data: data, encoding: .utf8))
            // print(response)
            
            let productResponse = try JSONDecoder().decode(Product.self, from: data)
            product = productResponse
            
        }catch{
            print(error)
        }
        
        return product
    }
    
  //func without parameter plus implementing generic
    func getDataWithGeneric<T:Codable>()async throws -> T  {

        let urlString = "https://dummyjson.com/products/1"
        
        guard let url = URL(string: urlString) else { throw URLError(.badURL)}
        
        let (data,_) =  try await URLSession.shared.data(from: url)
        
        let responseData = try JSONDecoder().decode(T.self, from: data)
        
        return responseData
        
    }    
    
}

