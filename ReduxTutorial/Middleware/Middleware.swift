// Swift v6.0
// Created in 2026

protocol Middleware {
    func handle(action: AppActions, next: @escaping (AppActions) -> Void)
}
