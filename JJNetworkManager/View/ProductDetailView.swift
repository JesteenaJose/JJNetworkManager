//
//  ContentView.swift
//  JJNetworkManager
//
//  Created by macbook on 09/12/26.
//

import SwiftUI

struct ProductDetailView: View {
    
 @State  var product : Product?
    
    var body: some View {
        VStack {
            
            Group {
                if let product = product {
                    Text(product.title)
                    Text(product.description)
                } else {
                    Text("No Data Found")
                }
            }
            
          
           
            
        }.task {
            //here await is used for  Manager.shared.getData()
           //  product = await Manager.shared.getData()
          
            //Get a single product
            do {
                product = try await Manager.shared.getDataWithGeneric(from: EndPoints.getSingleProduct(1))

            }catch {
                print(error)
            }
        }
        
    }
}

struct PostView_Previews: PreviewProvider {
    static var previews: some View {
        ProductDetailView()
    }
}
