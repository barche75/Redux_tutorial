// Swift v6.0
// Created in 2026

import Foundation

enum CartActions: Equatable {
    case clear
    case remove(product: ProductModel)
    case add(product: ProductModel)
}
