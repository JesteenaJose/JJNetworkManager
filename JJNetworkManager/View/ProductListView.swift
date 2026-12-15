//
//  ProductListView.swift
//  JJNetworkManager
//
//  Created by macbook on 14/12/26.
//

import SwiftUI

struct ProductListView: View {
    
    @State var productArray : [Product] = []
    
    var body: some View {
        VStack {
            
            ForEach(productArray ,id: \.self) { product in
                Text(product.title)
            }
            
        }.task {
            
            //Get all products
            do {
                
                let productResponse :ProductResponse = try await Manager.shared.getDataWithGeneric(from: EndPoints.getAllProduct)
                
                productArray = productResponse.products
            }catch {
                print(error.localizedDescription)
            }
           
        }
        
    }
}

struct ProductListView_Previews: PreviewProvider {
    static var previews: some View {
        ProductListView()
    }
}
