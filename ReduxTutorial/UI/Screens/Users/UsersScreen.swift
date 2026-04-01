// Swift v6.0
// Created in 2026

import SwiftUI

struct UsersContainer: View {
    @Environment(Store.self) private var store
    
    var body: some View {
        UsersScreen(
            screenState: UsersConnector.connect(state: store.state),
            screenAction: UsersConnector.connect(action: store.dispatch)
        )
    }
}

struct UsersScreen: View {
    
    @State private var isPresented = false
    
    let screenState: ScreenState
    let screenAction: (ScreenAction) -> Void
    
    var body: some View {
        NavigationStack {
            List {
                Section {
                    VStack(alignment: .leading, spacing: 32) {
                        HStack {
                            Label("orders count", systemImage: "basket.fill")
                            Spacer()
                            Text(screenState.ordersCount)
                        }
                        HStack {
                            Label("money spent", systemImage: "rublesign.circle.fill")
                            Spacer()
                            Text(screenState.moneySpent)
                        }
                        HStack {
                            Label("products bought", systemImage: "receipt")
                            Spacer()
                            Text(screenState.productsBought)
                        }
                    }
                    .listRowSeparator(.hidden)
                }
            }
            .navigationTitle("User")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Image(screenState.currentUserImageName)
                        .resizable()
                        .frame(width: 36, height: 36)
                        .scaledToFit()
                        .clipShape(Circle())
                        .onTapGesture {
                            isPresented.toggle()
                        }
                }
            }
            .popover(isPresented: $isPresented) {
                HStack(spacing: 32) {
                    ForEach(screenState.users) { user in
                        AvatarView(user: user)
                            .onTapGesture {
                                screenAction(.changeUser(user))
                                isPresented.toggle()
                            }
                    }
                }
                .presentationDetents([.height(200)])
            }
        }
    }
}

extension UsersScreen {
    struct ScreenState {
        let currentUserImageName: String
        let users: [UserModel]
        let ordersCount: String
        let moneySpent: String
        let productsBought: String
    }
    
    enum ScreenAction {
        case changeUser(UserModel)
    }
}
