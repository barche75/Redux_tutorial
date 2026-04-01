// Swift v6.0
// Created in 2026

import SwiftUI

struct CartContainer: View {
    
    @Environment(Store.self) private var store
    
    var body: some View {
        CartScreen(
            screenState: CartConnector.connect(state: store.state),
            screenAction: CartConnector.connect(action: store.dispatch)
        )
    }
}

struct CartScreen: View {
    
    let screenState: ScreenState
    let screenAction: (ScreenAction) -> Void
    
    var body: some View {
        NavigationStack {
            List {
                HStack {
                    Spacer()
                    Text(screenState.totalPrice)
                    Image(systemName: "rublesign")
                }
                .listRowSeparator(.hidden)
                
                ForEach(screenState.products) { product in
                    ProductCellView(
                        product: product,
                        buttonType: .delete,
                        onButtonTap: {
                            screenAction(.removeFromCart(product: product))
                        }
                    )
                    .listRowSeparator(.hidden)
                }
            }
            .navigationTitle("Cart")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        screenAction(.checkout(products: screenState.products))
                    } label: {
                        Image(systemName: "wallet.bifold.fill")
                            .foregroundStyle(Color.accentColor)
                    }
                }
            }
        }
    }
}

extension CartScreen {
    struct ScreenState {
        let totalPrice: String
        let products: [ProductModel]
    }
    
    enum ScreenAction {
        case removeFromCart(product: ProductModel)
        case checkout(products: [ProductModel])
    }
}

#Preview {
    CartScreen(
        screenState: .init(totalPrice: "9.99", products: ProductModel.mock),
        screenAction: { _ in }
    )
}

#Preview {
    CartScreen(
        screenState: .init(totalPrice: "6.77", products: Array(ProductModel.mock.prefix(5))),
        screenAction: { _ in }
    )
}

#Preview {
    CartScreen(
        screenState: .init(totalPrice: "0.0", products: []),
        screenAction: { _ in }
    )
}
