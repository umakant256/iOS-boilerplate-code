//
//  APIEndpoint.swift
//  iOS-boilerplate-code
//
//  Created by Umakant Patil on 24/11/25.
//

import Foundation

protocol APIEndpoint {
    var path: String { get }
    var method: HTTPMethod { get }
    var headers: [String: String]? { get }
    var body: Data? { get }
    var queryParameters: [String: String]? { get }
}

extension APIEndpoint {
    var headers: [String: String]? {
        return nil
    }
    
    var body: Data? {
        return nil
    }
    
    var queryParameters: [String: String]? {
        return nil
    }
}

enum Endpoint: APIEndpoint {
    case login(email: String, password: String)
    case getUser(id: String)
    case updateUser(id: String, user: User)
    
    var path: String {
        switch self {
        case .login:
            return "/auth/login"
        case .getUser(let id):
            return "/users/\(id)"
        case .updateUser(let id, _):
            return "/users/\(id)"
        }
    }
    
    var method: HTTPMethod {
        switch self {
        case .login, .updateUser:
            return .post
        case .getUser:
            return .get
        }
    }
    
    var headers: [String: String]? {
        return ["Content-Type": "application/json"]
    }
    
    var body: Data? {
        switch self {
        case .login(let email, let password):
            let payload = ["email": email, "password": password]
            return try? JSONSerialization.data(withJSONObject: payload)
        case .updateUser(_, let user):
            return try? JSONEncoder().encode(user)
        default:
            return nil
        }
    }
}

