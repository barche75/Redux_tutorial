// Swift v6.0
// Created in 2026

import Foundation

func reduce(state: AppState, action: OrdersActions) -> OrdersState {
    var updatedOrdersState = state.ordersState
    
    switch action {
    case .createOrderWith(let products) where !products.isEmpty:
        let userID = state.usersState.currentUserID
        var userOrders = state.ordersState.orders[userID] ?? []
        userOrders.append(products)
        updatedOrdersState.orders[userID] = userOrders
        
    default:
        break
    }
    
    return updatedOrdersState
}
