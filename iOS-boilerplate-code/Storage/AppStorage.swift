//
//  AppStorage.swift
//  iOS-boilerplate-code
//
//  Created by Umakant Patil on 24/11/25.
//

import Foundation

final class AppStorage {
    static let shared = AppStorage()
    private let userDefaults: UserDefaults
    
    private init(userDefaults: UserDefaults = .standard) {
        self.userDefaults = userDefaults
    }
    
    func save<T: Codable>(_ value: T, forKey key: String) throws {
        let encoder = JSONEncoder()
        do {
            let data = try encoder.encode(value)
            userDefaults.set(data, forKey: key)
            Logger.debug("Saved value for key: \(key)")
        } catch {
            Logger.error("Failed to save value for key: \(key)", error: error)
            throw StorageError.saveFailed
        }
    }
    
    func load<T: Codable>(_ type: T.Type, forKey key: String) throws -> T? {
        guard let data = userDefaults.data(forKey: key) else {
            return nil
        }
        
        let decoder = JSONDecoder()
        do {
            let value = try decoder.decode(type, from: data)
            Logger.debug("Loaded value for key: \(key)")
            return value
        } catch {
            Logger.error("Failed to load value for key: \(key)", error: error)
            throw StorageError.loadFailed
        }
    }
    
    func saveString(_ value: String, forKey key: String) {
        userDefaults.set(value, forKey: key)
    }
    
    func loadString(forKey key: String) -> String? {
        return userDefaults.string(forKey: key)
    }
    
    func saveBool(_ value: Bool, forKey key: String) {
        userDefaults.set(value, forKey: key)
    }
    
    func loadBool(forKey key: String) -> Bool {
        return userDefaults.bool(forKey: key)
    }
    
    func saveInt(_ value: Int, forKey key: String) {
        userDefaults.set(value, forKey: key)
    }
    
    func loadInt(forKey key: String) -> Int {
        return userDefaults.integer(forKey: key)
    }
    
    func remove(forKey key: String) {
        userDefaults.removeObject(forKey: key)
        Logger.debug("Removed value for key: \(key)")
    }
    
    func clearAll() {
        if let bundleID = Bundle.main.bundleIdentifier {
            userDefaults.removePersistentDomain(forName: bundleID)
        }
        Logger.info("Cleared all UserDefaults")
    }
}

