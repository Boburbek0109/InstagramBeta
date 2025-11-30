//
//  ProfileView.swift
//  InstagramBeta
//
//  Created by Bobur Sobirjanov on 4/22/25.
//

import SwiftUI

struct ProfileView: View{
    
    let user: User
    
    var gridItems: [GridItem] = [
        .init(.flexible(), spacing: 1),
        .init(.flexible(), spacing: 1),
        .init(.flexible(), spacing: 1)
    ]
    
    var imageDimension: CGFloat = (UIScreen.main.bounds.width / 3) - 1
    
    var posts: [Post] {
        return Post.MOCK_POSTS.filter({ $0.user?.username == user.username })
    }
    
    var body: some View {
            ScrollView {
                // header
                ProfileHeaderView(user: user)
                
                // post grid view
                
                PostGridView(posts: posts)
            }
            .navigationTitle("Profile")
            .navigationBarTitleDisplayMode(.inline)
    }
}


#Preview{
    ProfileView(user: User.MOCK_USERS[2])
}
