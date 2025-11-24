//
//  KeychainManager.swift
//  iOS-boilerplate-code
//
//  Created by Umakant Patil on 24/11/25.
//

import Foundation
import Security

final class KeychainManager {
    static let shared = KeychainManager()
    private let service: String
    
    private init() {
        self.service = Constants.Keychain.serviceName
    }
    
    func save(_ value: String, forKey key: String) -> Bool {
        guard let data = value.data(using: .utf8) else {
            Logger.error("Failed to convert string to data for key: \(key)")
            return false
        }
        
        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrService as String: service,
            kSecAttrAccount as String: key,
            kSecValueData as String: data
        ]
        
        SecItemDelete(query as CFDictionary)
        
        let status = SecItemAdd(query as CFDictionary, nil)
        
        if status == errSecSuccess {
            Logger.debug("Saved value to keychain for key: \(key)")
            return true
        } else {
            Logger.error("Failed to save to keychain for key: \(key), status: \(status)")
            return false
        }
    }
    
    func load(forKey key: String) -> String? {
        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrService as String: service,
            kSecAttrAccount as String: key,
            kSecReturnData as String: true,
            kSecMatchLimit as String: kSecMatchLimitOne
        ]
        
        var result: AnyObject?
        let status = SecItemCopyMatching(query as CFDictionary, &result)
        
        if status == errSecSuccess,
           let data = result as? Data,
           let value = String(data: data, encoding: .utf8) {
            Logger.debug("Loaded value from keychain for key: \(key)")
            return value
        } else {
            if status != errSecItemNotFound {
                Logger.error("Failed to load from keychain for key: \(key), status: \(status)")
            }
            return nil
        }
    }
    
    func delete(forKey key: String) -> Bool {
        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrService as String: service,
            kSecAttrAccount as String: key
        ]
        
        let status = SecItemDelete(query as CFDictionary)
        
        if status == errSecSuccess || status == errSecItemNotFound {
            Logger.debug("Deleted value from keychain for key: \(key)")
            return true
        } else {
            Logger.error("Failed to delete from keychain for key: \(key), status: \(status)")
            return false
        }
    }
    
    func getToken() -> String? {
        return load(forKey: Constants.Keychain.tokenKey)
    }
    
    func saveToken(_ token: String) -> Bool {
        return save(token, forKey: Constants.Keychain.tokenKey)
    }
    
    func deleteToken() -> Bool {
        return delete(forKey: Constants.Keychain.tokenKey)
    }
    
    func getRefreshToken() -> String? {
        return load(forKey: Constants.Keychain.refreshTokenKey)
    }
    
    func saveRefreshToken(_ token: String) -> Bool {
        return save(token, forKey: Constants.Keychain.refreshTokenKey)
    }
    
    func deleteRefreshToken() -> Bool {
        return delete(forKey: Constants.Keychain.refreshTokenKey)
    }
}

