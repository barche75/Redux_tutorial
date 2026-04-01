// Swift v6.0
// Created in 2026

import Foundation

struct UsersConnector {
    private init() {}
    
    static func connect(state: AppState) -> UsersScreen.ScreenState {
        let currentUserID = state.usersState.currentUserID
        let imageName = state.usersState.users[currentUserID]?.name ?? "noUser"
        let users = state.usersState.users.values.sorted { $0.name < $1.name }
        
        let userOrders = state.ordersState.orders[currentUserID] ?? []
        let ordersCount = userOrders.count
        let flatOrders = userOrders.flatMap(\.self)
        let moneySpent = flatOrders.reduce(0) { $0 + $1.price }
        let productsBought = flatOrders.count
        
        let screenState = UsersScreen.ScreenState(
            currentUserImageName: imageName,
            users: users,
            ordersCount: String(ordersCount),
            moneySpent: String(format: "%.2f", moneySpent),
            productsBought: String(productsBought)
        )
        return screenState
    }
    
    static func connect(action: @escaping (AppActions) -> Void) -> (UsersScreen.ScreenAction) -> Void {
        return { screenAction in
            switch screenAction {
            case .changeUser(let user):
                action(.user(.switch(user: user)))
            }
        }
    }
}
