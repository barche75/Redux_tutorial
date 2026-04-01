// Swift v6.0
// Created in 2026

import Foundation

struct CartConnector {
    
    private init() {}
    
    static func connect(state: AppState) -> CartScreen.ScreenState {
        let currentUserID = state.usersState.currentUserID
        let productsIDs = state.cartState.carts[currentUserID] ?? []
        let products = productsIDs.compactMap { state.productsState.products[$0] }
        let price = products.reduce(0) { $0 + $1.price }
        
        let screenState = CartScreen.ScreenState(
            totalPrice: String(format: "%.2f", price),
            products: products
        )
        return screenState
    }
    
    static func connect(action: @escaping (AppActions) -> Void) -> (CartScreen.ScreenAction) -> Void {
        return { screenAction in
            switch screenAction {
            case .removeFromCart(let product):
                action(.cart(.remove(product: product)))
            case .checkout(let products):
                action(.orders(.createOrderWith(products: products)))
                action(.cart(.clear))
            }
        }
    }
}
