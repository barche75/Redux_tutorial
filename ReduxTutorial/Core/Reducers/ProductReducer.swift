// Swift v6.0
// Created in 2026

import Foundation

func reduce(state: AppState, action: ProductActions) -> ProductsState {
    var updatedProductsState = state.productsState
     
    switch action {
    case .setInitial(let products):
        if updatedProductsState.products.isEmpty {
            updatedProductsState.products = Dictionary(uniqueKeysWithValues: products.map { ($0.id, $0) })
        }
        
    case .updatePrice(let product, let price):
        var updatedProduct = product
        updatedProduct.price = price
        updatedProductsState.products[product.id] = updatedProduct
        
    default:
        break
    }
    
    return updatedProductsState
}
