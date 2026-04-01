// Swift v6.0
// Created in 2026

final class ProductsService: Middleware {
    
    func handle(action: AppActions, next: @escaping (AppActions) -> Void) {
        switch action {
        case .product(let productAction) where productAction == .fetchProducts:
            fetchProducts(next: next)
        default:
            break
        }
    }
    
    private func fetchProducts(next: @escaping (AppActions) -> Void) {
        Task {
            try? await Task.sleep(for: .seconds(1))
            let products = ProductModel.mock
            next(.product(.setInitial(products: products)))
        }
    }
}
