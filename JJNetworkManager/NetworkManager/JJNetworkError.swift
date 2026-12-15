//
//  JJNetworkError.swift
//  JJNetworkManager
//
//  Created by macbook on 14/12/26.
//

import Foundation

enum NetworkError : Error,LocalizedError {
   case invalidURL
   case failedDecoding(Error)
   case invalidURLResponse
   case statusCode(Int)
   case connectionFailed(Error)
    
    var userMessage : String {
        switch self {
        case .invalidURL:
           return "Request Address is invalid"
        case .failedDecoding:
            return "Failed Decoding"
        case .invalidURLResponse:
            return "Unexpected response from server"
        case .statusCode(let code):
            return "Server return an error \(code)"
        case .connectionFailed:
            return "Check your internet connection"
        }
    }
    
    var errorDescription: String {
        return userMessage
    }
    
}

