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
    private  let session : URLSession
    private let decoder : JSONDecoder
    
    /*here init with URLSession is used for :-
        - Cancel individual calls via structured concurrency(Task.cancel())
     */
    //ensure
    init(session :URLSession = .shared,decoder : JSONDecoder = JSONDecoder()){
        self.session = session
        self.decoder = decoder
    }
    
  //func without parameter plus implementing generic
    func getDataWithGeneric<T:Codable>(
        from endPoint: EndPoints
    )async throws -> T  {
        
        let url = try endPoint.makeURL()
        let data : Data
        let response : URLResponse
        
        do {
            (data,response) =  try await session.data(from: url)
            
        }catch {
            throw  NetworkError.connectionFailed(error)
        }
        
        guard let httpResponse = response as? HTTPURLResponse else {throw NetworkError.invalidURLResponse}
        
        guard (200...299).contains(httpResponse.statusCode) else {throw NetworkError.statusCode(httpResponse.statusCode)}
        
        do {
            let responseData = try decoder.decode(T.self, from: data)
            return responseData
        }catch {
            throw NetworkError.failedDecoding(error)
        }

        
    }    
    
}

