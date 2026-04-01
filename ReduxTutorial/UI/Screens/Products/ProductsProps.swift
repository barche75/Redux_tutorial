// Swift v6.0
// Created in 2026



struct ProductsProps {
    let products: [ProductModel]
    let onAppear: () -> Void
    let addToCart: (ProductModel) -> Void
}

extension ProductsProps {
    init(_ store: Store) {
        self.products = store.state.productsState.products.values.sorted { $0.name < $1.name }
        self.onAppear = {
            store.dispatch(.product(.fetchProducts))
        }
        self.addToCart = {
            store.dispatch(.cart(.add(product: $0)))
        }
    }
}
