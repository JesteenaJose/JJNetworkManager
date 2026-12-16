//
//  ProductListView.swift
//  JJNetworkManager
//
//  Created by macbook on 14/12/26.
//

import SwiftUI

struct ProductListView: View {
    
    @State var productArray : [Product] = []
    @State var searchText : String = ""
    
    var body: some View {
        
        NavigationStack {
            ScrollView {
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
            }.searchable(text: $searchText,prompt: "Search Product").onSubmit(of: .search) {
                
                Task {
                    do {
                        let productResponse :ProductResponse =    try  await Manager.shared.getDataWithGeneric(from: EndPoints.searchProduct(searchText))
                        productArray =  productResponse.products
                    }catch {
                        print(error.localizedDescription)
                    }
                }
               
               
            }
        }
        
    }
}

struct ProductListView_Previews: PreviewProvider {
    static var previews: some View {
        ProductListView()
    }
}
