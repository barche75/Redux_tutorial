// Swift v6.0
// Created in 2026

struct AppState {
    var usersState = UsersState()
    var productsState = ProductsState()
    var cartState = CartState(carts: [:])
    var ordersState = OrdersState(orders: [:])
}
