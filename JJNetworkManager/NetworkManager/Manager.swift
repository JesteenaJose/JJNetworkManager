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
    func getDataWithGeneric<T:Codable>(
        from endPoint: EndPoints
    )async throws -> T  {
        
        let url = try endPoint.makeURL()
        let data : Data
        let response : URLResponse
        
        do {
            (data,response) =  try await URLSession.shared.data(from: url)
            
        }catch {
            throw  NetworkError.connectionFailed(error)
        }
        
        guard let httpResponse = response as? HTTPURLResponse else {throw NetworkError.invalidURLResponse}
        
        guard (200...299).contains(httpResponse.statusCode) else {throw NetworkError.statusCode(httpResponse.statusCode)}
        
        do {
            let responseData = try JSONDecoder().decode(T.self, from: data)
            return responseData
        }catch {
            throw NetworkError.failedDecoding(error)
        }

        
    }    
    
}

