//
//  User.swift
//  iOS-boilerplate-code
//
//  Created by Umakant Patil on 24/11/25.
//

import Foundation

struct User: Codable, Equatable {
    let id: String
    let email: String
    let name: String?
    let avatarUrl: String?
    
    enum CodingKeys: String, CodingKey {
        case id
        case email
        case name
        case avatarUrl = "avatar_url"
    }
}

struct LoginResponse: Codable {
    let token: String
    let refreshToken: String?
    let user: User
}

