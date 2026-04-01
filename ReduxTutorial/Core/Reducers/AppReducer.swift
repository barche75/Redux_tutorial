// Swift v6.0
// Created in 2026

import Foundation

func reduce(state: AppState, action: AppActions) -> AppState {
    var updated = state
    
    switch action {
    case .product(let productActions):
        updated.productsState = reduce(state: state, action: productActions)
        
    case .user(let userActions):
        updated.usersState = reduce(state: state, action: userActions)
        
    case .cart(let cartActions):
        updated.cartState = reduce(state: state, action: cartActions)
        
    case .orders(let ordersActions):
        updated.ordersState = reduce(state: state, action: ordersActions)
    }
    
    return updated
}
