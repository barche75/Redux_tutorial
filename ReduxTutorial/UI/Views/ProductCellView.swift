// Swift v6.0
// Created in 2026

import SwiftUI

struct ProductCellView: View {
    
    enum ButtonType {
        case cart
        case delete
        case none
    }
    
    private let product: ProductModel
    private let buttonType: ButtonType
    private let onCellTap: () -> Void
    private let onButtonTap: () -> Void
    
    init(
        product: ProductModel,
        buttonType: ButtonType = .none,
        onCellTap: @escaping () -> Void = {},
        onButtonTap: @escaping () -> Void = {}
    ) {
        self.product = product
        self.buttonType = buttonType
        self.onCellTap = onCellTap
        self.onButtonTap = onButtonTap
    }
    
    var body: some View {
        HStack {
            HStack {
                VStack(alignment: .leading, spacing: 8) {
                    Text(product.name)
                        .font(.title3)
                    Text(product.price, format: .currency(code: "RUB"))
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                        .padding(.leading, 4)
                }
                
                Spacer()
            }
            .contentShape(Rectangle())
            .onTapGesture {
                onCellTap()
            }
            
            Button {
                onButtonTap()
            } label: {
                Image(systemName: imageName(for: buttonType))
                    .resizable()
                    .scaledToFit()
                    .symbolRenderingMode(.multicolor)
                    .frame(width: 32, height: 32)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
    
    private func imageName(for type: ProductCellView.ButtonType) -> String {
        switch type {
        case .cart:
            return "cart.circle.fill"
        case .delete:
            return "minus.circle.fill"
        case .none:
            return ""
        }
    }
}

#Preview {
    ProductCellView(product: ProductModel.mock.first!, onCellTap: {}, onButtonTap: {})
        .padding()
}
