// Swift v6.0
// Created in 2026

import Foundation

func reduce(state: AppState, action: CartActions) -> CartState {
    var updatedCartState = state.cartState
    
    switch action {
    case .clear:
        let userID = state.usersState.currentUserID
        updatedCartState.carts.removeValue(forKey: userID)
        
    case .remove(let product):
        let userID = state.usersState.currentUserID
        let productsIDs = state.cartState.carts[userID]
        let filteredProductsIDs = productsIDs?.filter { $0 != product.id }
        updatedCartState.carts[userID] = filteredProductsIDs
        
    case .add(let product):
        let userID = state.usersState.currentUserID
        if let _ = state.usersState.users[userID] {
            var productsIDs = state.cartState.carts[userID] ?? []
            productsIDs.append(product.id)
            updatedCartState.carts[userID] = productsIDs
        }
    }
    
    return updatedCartState
}
