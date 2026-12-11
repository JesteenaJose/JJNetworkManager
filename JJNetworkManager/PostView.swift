//
//  ContentView.swift
//  JJNetworkManager
//
//  Created by macbook on 09/12/26.
//

import SwiftUI

struct PostView: View {
    
 @State  var product : Product
    
    var body: some View {
        VStack {
            
                Text(product.title)
                Text(product.description)
           
            
        }.task {
            //here await is used for  Manager.shared.getData()
           //  product = await Manager.shared.getData()
          
            
            do {
               product = try await Manager.shared.getDataWithGeneric()

            }catch {
                print(error)
            }
        }
        
    }
}

struct PostView_Previews: PreviewProvider {
    static var previews: some View {
        PostView(product:
                    Product(id: 0, title: "No product found", description: "No data")
        )
    }
}
