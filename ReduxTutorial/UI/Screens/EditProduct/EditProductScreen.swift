// Swift v6.0
// Created in 2026

import SwiftUI

struct EditProductScreen: View {
    
    struct Props {
        let update: (Double, ProductModel) -> Void
    }
    
    @Environment(Store.self) private var store
    @Environment(\.dismiss) private var dismiss
    @State var price = ""
    @FocusState var isFocused: Bool
    
    private let product: ProductModel
    
    init(product: ProductModel) {
        self.product = product
        self.price = String(product.price)
    }
    
    var body: some View {
        
        let props = Props { newPrice, product in
            store.dispatch(.product(.updatePrice(product: product, price: newPrice)))
        }
        
        NavigationStack {
            VStack(alignment: .leading, spacing: 32) {
                ProductCellView(product: product)
                TextField("new price", text: $price)
                    .textFieldStyle(.roundedBorder)
                    .keyboardType(.decimalPad)
                    .focused($isFocused)
                
                Spacer()
            }
            .padding()
            .toolbarTitleDisplayMode(.inlineLarge)
            .navigationTitle("Edit product")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        let noDotPrice = price.replacingOccurrences(of: ",", with: ".")
                        if let newPrice = Double(noDotPrice) {
                            props.update(newPrice, product)
                        }
                        dismiss.callAsFunction()
                    } label: {
                        Image(systemName: imageName(price))
                            .resizable()
                            .frame(width: 24, height: 24)
                            .foregroundStyle(imageColor(price))
                            .animation(.default, value: price)
                    }
                }
            }
        }
        .onAppear {
            isFocused = true
        }
    }
    
    private func imageName(_ price: String) -> String {
        if let price = Double(price.replacingOccurrences(of: ",", with: ".")), price > 0 {
            return "checkmark.seal.fill"
        } else {
            return "xmark.circle"
        }
    }
    
    private func imageColor(_ price: String) -> Color {
        if let price = Double(price.replacingOccurrences(of: ",", with: ".")), price > 0 {
            return Color.green
        } else {
            return Color.accentColor
        }
    }
}

#Preview {
    EditProductScreen(product: ProductModel.mock.first!)
}
