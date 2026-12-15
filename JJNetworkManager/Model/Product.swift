//
//  Product.swift
//  JJNetworkManager
//
//  Created by macbook on 09/12/26.
//

import Foundation

struct ProductResponse : Codable,Hashable {
    let products : [Product]
}



struct Product : Codable,Hashable{
    let id : Int
    let  title : String
    let description : String
}
