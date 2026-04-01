// Swift v6.0
// Created in 2026

import Foundation

enum AppActions: Equatable {
    case product(ProductActions)
    case user(UserActions)
    case cart(CartActions)
    case orders(OrdersActions)
}
