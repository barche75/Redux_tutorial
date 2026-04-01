// Swift v6.0
// Created in 2026

import SwiftUI

struct AvatarView: View {
    
    private let user: UserModel
    
    init(user: UserModel) {
        self.user = user
    }
    
    var body: some View {
        VStack(alignment: .center, spacing: 2) {
            ZStack {
                Circle()
                    .foregroundStyle(Color.accentColor)
                Circle()
                    .foregroundStyle(Color.secondary)
                    .padding(4)
                
                Image(systemName: "person.crop.circle.fill")
                    .resizable()
                    .scaledToFit()
                
                Image(user.name)
                    .resizable()
                    .scaledToFit()
            }
            .frame(width: 100, height: 100)
            .clipShape(Circle())
            
            Text(user.name)
                .font(.headline)
        }
        .minimumScaleFactor(0.5)
    }
}

#Preview {
    AvatarView(user: UserModel.mock.first!)
}
