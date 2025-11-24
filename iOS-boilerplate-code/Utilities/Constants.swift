//
//  Constants.swift
//  iOS-boilerplate-code
//
//  Created by Umakant Patil on 24/11/25.
//

import Foundation

enum Constants {
    enum API {
        static let baseURL = "https://api.example.com"
        static let timeout: TimeInterval = 30.0
    }
    
    enum Keychain {
        static let serviceName = "com.iosboilerplate.app"
        static let tokenKey = "authToken"
        static let refreshTokenKey = "refreshToken"
    }
    
    enum UserDefaults {
        static let userIdKey = "userId"
        static let userEmailKey = "userEmail"
    }
    
    enum Cache {
        static let imageCacheCountLimit = 100
        static let imageCacheTotalCostLimit = 50 * 1024 * 1024
    }
}

