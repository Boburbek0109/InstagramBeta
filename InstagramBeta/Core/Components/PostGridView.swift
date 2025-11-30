//
//  PostGridView.swift
//  InstagramBeta
//
//  Created by Bobur Sobirjanov on 5/4/25.
//

import SwiftUI

struct PostGridView: View{
    var posts: [Post]
    
    var gridItems: [GridItem] = [
        .init(.flexible(), spacing: 1),
        .init(.flexible(), spacing: 1),
        .init(.flexible(), spacing: 1)
    ]
    
    var imageDimension: CGFloat = (UIScreen.main.bounds.width / 3) - 1

    
    var body: some View {
        LazyVGrid(columns: gridItems, spacing: 1){
            ForEach(posts) { post in
                Image(post.imageUrl)
                    .resizable()
                    .scaledToFill()
                    .frame(width: imageDimension, height: imageDimension)
                    .clipped()
            }
        }
    }
}


#Preview {
    PostGridView(posts: Post.MOCK_POSTS)
}
