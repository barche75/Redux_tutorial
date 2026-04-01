// Swift v6.0
// Created in 2026

import SwiftUI

struct ProductContainer: View {
    
    @Environment(Store.self) private var store
    
    var body: some View {
        ProductsScreen(props: ProductsProps(store))
    }
}

struct ProductsScreen: View {
    
    @State private var productDetail: ProductModel?
    let props: ProductsProps
    
    var body: some View {
        NavigationStack {
            List {
                ForEach(props.products) { product in
                    ProductCellView(
                        product: product,
                        buttonType: .cart,
                        onCellTap: {
                            productDetail = product
                        },
                        onButtonTap: {
                            props.addToCart(product)
                        }
                    )
                    .listRowSeparator(.hidden)
                }
            }
            .navigationTitle("Products")
        }
        .onAppear {
            props.onAppear()
        }
        .overlay {
            if props.products.isEmpty {
                ProgressView()
                    .progressViewStyle(.circular)
            }
        }
        .popover(item: $productDetail) { product in
            EditProductScreen(product: product)
                .presentationDetents([.large])
        }
    }
}

#Preview {
    ProductsScreen(
        props: ProductsProps(
            products: ProductModel.mock,
            onAppear: {},
            addToCart: { _ in }
        )
    )
}
