//
//  RequestBuilder.swift
//  iOS-boilerplate-code
//
//  Created by Umakant Patil on 24/11/25.
//

import Foundation

final class RequestBuilder {
    private let baseURL: String
    private let keychainManager: KeychainManager
    
    init(baseURL: String, keychainManager: KeychainManager = KeychainManager.shared) {
        self.baseURL = baseURL
        self.keychainManager = keychainManager
    }
    
    func buildRequest(from endpoint: APIEndpoint) throws -> URLRequest {
        guard var urlComponents = URLComponents(string: baseURL + endpoint.path) else {
            throw NetworkError.invalidURL
        }
        
        if let queryParams = endpoint.queryParameters {
            urlComponents.queryItems = queryParams.map { URLQueryItem(name: $0.key, value: $0.value) }
        }
        
        guard let url = urlComponents.url else {
            throw NetworkError.invalidURL
        }
        
        var request = URLRequest(url: url)
        request.httpMethod = endpoint.method.rawValue
        request.timeoutInterval = Constants.API.timeout
        
        var headers = endpoint.headers ?? [:]
        
        if let token = keychainManager.getToken() {
            headers["Authorization"] = "Bearer \(token)"
        }
        
        headers.forEach { request.setValue($0.value, forHTTPHeaderField: $0.key) }
        
        if let body = endpoint.body {
            request.httpBody = body
        }
        
        return request
    }
}

