// Swift v6.0
// Created in 2026

import Foundation

struct UserModel: Identifiable, Hashable {
    let id: String
    let name: String
}

extension UserModel {
    static let mock: [Self] = [
        UserModel(id: "B1CC3B92-B5AB-4665-BAD8-1025473939FF", name: "Bar"),
        UserModel(id: "45BFB8E7-BAA9-437C-AAC5-DE9E378DD742", name: "Buz"),
        UserModel(id: "1761D2C3-46AF-4B50-B9AA-36E3E41A625F", name: "Foo")
    ]
}
