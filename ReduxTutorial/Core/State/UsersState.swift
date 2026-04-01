// Swift v6.0
// Created in 2026

struct UsersState {
    var currentUserID = ""
    var users: [String: UserModel] = Dictionary(uniqueKeysWithValues: UserModel.mock.map { ($0.id, $0) })
}
