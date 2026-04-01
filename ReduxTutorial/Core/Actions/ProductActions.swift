// Swift v6.0
// Created in 2026

import Foundation

enum ProductActions: Equatable {
    case fetchProducts
    case setInitial(products: [ProductModel])
    case updatePrice(product: ProductModel, price: Double)
}
