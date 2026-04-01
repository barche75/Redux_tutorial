// Swift v6.0
// Created in 2026

import Foundation

struct ProductModel: Identifiable, Hashable {
    let id: String
    let name: String
    var price: Double
}

extension ProductModel {
    static let mock: [Self] = [
        ProductModel(id: "83364CC2-DED1-480D-98ED-6F447282C736", name: "🍎 Apple",  price: 1.99),
        ProductModel(id: "6B15FDA7-9703-44D7-8C9D-09FC22B6769F", name: "🥝 Kiwi",    price: 0.99),
        ProductModel(id: "A5DB3051-0C76-4A2E-8097-E7F789A33962", name: "🍌 Banana",  price: 2.49),
        ProductModel(id: "023E2BB3-0CE0-45ED-A11E-D78247FF48B7", name: "🍒 Cherry",  price: 3.49),
        ProductModel(id: "AA90AAB3-A254-4988-89FF-7F40C3841038", name: "🍋 Lemon",   price: 0.49),
        ProductModel(id: "A1E27AD5-A16D-4AD6-8F8D-26B5C2BE15EA", name: "🍗 Chicken", price: 1.80),
        ProductModel(id: "97A07C7C-92EF-41E1-B867-B5DA711275A1", name: "🍕 Pizza",   price: 1.50),
        ProductModel(id: "F026C413-5C3A-4A77-BCAC-9056EB956792", name: "🥩 Steak",   price: 8.00),
        ProductModel(id: "8F55CA88-6590-4AF8-84D5-0FC6A571D163", name: "🧀 Cheese",  price: 3.50),
        ProductModel(id: "C3EF3B53-2101-4216-B713-97E8D0AFA86D", name: "🥗 Salad",   price: 2.00)
    ]
}
