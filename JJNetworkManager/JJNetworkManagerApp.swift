//
//  JJNetworkManagerApp.swift
//  JJNetworkManager
//
//  Created by macbook on 09/12/26.
//

import SwiftUI

@main
struct JJNetworkManagerApp: App {
    var body: some Scene {
        WindowGroup {
            PostView(product:
                        Product(id: 0, title: "No product found", description: "No data")
            )
            
        }
    }
}
