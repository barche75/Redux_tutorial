// Swift v6.0
// Created in 2026

import SwiftUI

@main
struct ReduxTutorialApp: App {
    
    @State private var store = Store(
        initialState: AppState(),
        reducer: reduce,
        middleware: [
            ProductsService()
        ]
    )
    
    var body: some Scene {
        WindowGroup {
            TabView {
                ProductContainer()
                    .tabItem {
                        Image(systemName: "list.clipboard.fill")
                    }
                
                CartContainer()
                    .tabItem {
                        Image(systemName: "cart")
                    }
                
                UsersContainer()
                    .tabItem {
                        Image(systemName: "person.2.circle.fill")
                    }
            }
            .preferredColorScheme(.dark)
            .environment(store)
        }
    }
}
