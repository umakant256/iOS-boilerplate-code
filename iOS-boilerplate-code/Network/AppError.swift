//
//  AppError.swift
//  iOS-boilerplate-code
//
//  Created by Umakant Patil on 24/11/25.
//

import Foundation

enum AppError: LocalizedError {
    case network(NetworkError)
    case storage(StorageError)
    case validation(String)
    case unknown(Error)
    
    var errorDescription: String? {
        switch self {
        case .network(let error):
            return error.errorDescription
        case .storage(let error):
            return error.errorDescription
        case .validation(let message):
            return message
        case .unknown(let error):
            return error.localizedDescription
        }
    }
}

enum StorageError: LocalizedError {
    case saveFailed
    case loadFailed
    case deleteFailed
    case keyNotFound
    
    var errorDescription: String? {
        switch self {
        case .saveFailed:
            return "Failed to save data"
        case .loadFailed:
            return "Failed to load data"
        case .deleteFailed:
            return "Failed to delete data"
        case .keyNotFound:
            return "Key not found in storage"
        }
    }
}

