//
//  Post.swift
//  InstagramBeta
//
//  Created by Bobur Sobirjanov on 5/3/25.
//

import Foundation

struct Post: Identifiable, Hashable, Codable {
    let id: String
    let ownerUid: String
    let caption: String
    var likes: Int
    let imageUrl: String
    let timestamp: Date
    var user: User?
}

extension Post {
    static var MOCK_POSTS: [Post] = [
        .init(
            id: NSUUID().uuidString,
            ownerUid: NSUUID().uuidString,
            caption: "Hello, world!",
            likes: 78,
            imageUrl: "tutu-tutu-1",
            timestamp: Date(),
            user: User.MOCK_USERS[4]
        ),
        .init(
            id: NSUUID().uuidString,
            ownerUid: NSUUID().uuidString,
            caption: "Hello, world!1",
            likes: 67,
            imageUrl: "Sumaya-1",
            timestamp: Date(),
            user: User.MOCK_USERS[0]
        ),
        .init(
            id: NSUUID().uuidString,
            ownerUid: NSUUID().uuidString,
            caption: "Hello, world!2",
            likes: 56,
            imageUrl: "WhiteCat",
            timestamp: Date(),
            user: User.MOCK_USERS[3]
        ),
        .init(
            id: NSUUID().uuidString,
            ownerUid: NSUUID().uuidString,
            caption: "Hello, world!3",
            likes: 45,
            imageUrl: "tutu-tutu-2",
            timestamp: Date(),
            user: User.MOCK_USERS[2]
        ),
        .init(
            id: NSUUID().uuidString,
            ownerUid: NSUUID().uuidString,
            caption: "Hello, world!4",
            likes: 34,
            imageUrl: "WhiteCatGirl",
            timestamp: Date(),
            user: User.MOCK_USERS[1]
        ),
    ]
}
