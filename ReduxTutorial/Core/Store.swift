// Swift v6.0
// Created in 2026

import Foundation

@Observable
final class Store {
    private(set) var state: AppState
    private let reducer: (AppState, AppActions) -> AppState
    private let middleware: [Middleware]
    
    init(
        initialState: AppState,
        reducer: @escaping (AppState, AppActions) -> AppState,
        middleware: [Middleware]
    ) {
        self.state = initialState
        self.reducer = reducer
        self.middleware = middleware
    }
    
    func dispatch(_ action: AppActions) {
        self.state = reduce(state: state, action: action)
        
        self.middleware.forEach { $0.handle(action: action, next: dispatch) }
    }
}
