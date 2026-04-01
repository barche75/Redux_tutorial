// Swift v6.0
// Created in 2026

import Foundation

func reduce(state: AppState, action: UserActions) -> UsersState {
    var updatedUsersState = state.usersState
    switch action {
    case .switch(user: let user):
        updatedUsersState.currentUserID = user.id
    }
    return updatedUsersState
}
