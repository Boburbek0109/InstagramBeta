//
//  User.swift
//  InstagramBeta
//
//  Created by Bobur Sobirjanov on 5/1/25.
//

import Foundation

struct User: Identifiable, Hashable, Codable {
    let id: String
    var username: String
    var profileImageUrl: String?
    var fullName: String?
    var bio: String?
    let email: String
}

extension User{
    static var MOCK_USERS: [User] = [
        .init(id: NSUUID().uuidString, username: "tutu", profileImageUrl: "tutu-tutu-1", fullName: "Tutu", bio: "Sowtware Engineer", email: "tutu@gmail.com"),
        .init(id: NSUUID().uuidString, username: "Sumaya", profileImageUrl: "Sumaya-1", fullName: "Sumaya Sh.", bio: "Girl", email: "Sumaya11@gmail.com"),
        .init(id: NSUUID().uuidString, username: "tutu-tutu-2", profileImageUrl: "tutu-tutu-2", fullName: "Tutu2", bio: "My Cat", email: "tutu2@gmail.com"),
        .init(id: NSUUID().uuidString, username: "WhiteCatGirl", profileImageUrl: "WhiteCatGirl", fullName: nil, bio: "My Cat", email: "WhiteCatGirl@gmail.com"),
        .init(id: NSUUID().uuidString, username: "WhiteCat", profileImageUrl: "WhiteCat", fullName: "SnowWhite", bio: "My Cat", email: "SnowWhite@gmail.com")
    ]
}
