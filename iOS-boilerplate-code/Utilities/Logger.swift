//
//  Logger.swift
//  iOS-boilerplate-code
//
//  Created by Umakant Patil on 24/11/25.
//

import Foundation
import OSLog

final class Logger {
    private static let subsystem = Bundle.main.bundleIdentifier ?? "com.iosboilerplate"
    private static let logger = OSLog(subsystem: subsystem, category: "App")
    
    static func info(_ message: String, file: String = #file, function: String = #function, line: Int = #line) {
        let fileName = (file as NSString).lastPathComponent
        let logMessage = "[\(fileName):\(line)] \(function) - \(message)"
        os_log("%{public}@", log: logger, type: .info, logMessage)
        #if DEBUG
        print("ℹ️ INFO: \(logMessage)")
        #endif
    }
    
    static func error(_ message: String, error: Error? = nil, file: String = #file, function: String = #function, line: Int = #line) {
        let fileName = (file as NSString).lastPathComponent
        var logMessage = "[\(fileName):\(line)] \(function) - \(message)"
        if let error = error {
            logMessage += " | Error: \(error.localizedDescription)"
        }
        os_log("%{public}@", log: logger, type: .error, logMessage)
        #if DEBUG
        print("❌ ERROR: \(logMessage)")
        #endif
    }
    
    static func debug(_ message: String, file: String = #file, function: String = #function, line: Int = #line) {
        let fileName = (file as NSString).lastPathComponent
        let logMessage = "[\(fileName):\(line)] \(function) - \(message)"
        os_log("%{public}@", log: logger, type: .debug, logMessage)
        #if DEBUG
        print("🔍 DEBUG: \(logMessage)")
        #endif
    }
    
    static func warning(_ message: String, file: String = #file, function: String = #function, line: Int = #line) {
        let fileName = (file as NSString).lastPathComponent
        let logMessage = "[\(fileName):\(line)] \(function) - \(message)"
        os_log("%{public}@", log: logger, type: .default, logMessage)
        #if DEBUG
        print("⚠️ WARNING: \(logMessage)")
        #endif
    }
}

