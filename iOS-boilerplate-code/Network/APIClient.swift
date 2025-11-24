//
//  APIClient.swift
//  iOS-boilerplate-code
//
//  Created by Umakant Patil on 24/11/25.
//

import Foundation

final class APIClient {
    private let session: URLSession
    private let requestBuilder: RequestBuilder
    private let networkMonitor: NetworkMonitor
    
    init(
        session: URLSession = .shared,
        requestBuilder: RequestBuilder,
        networkMonitor: NetworkMonitor = NetworkMonitor.shared
    ) {
        self.session = session
        self.requestBuilder = requestBuilder
        self.networkMonitor = networkMonitor
    }
    
    func request<T: Decodable>(_ endpoint: APIEndpoint, responseType: T.Type) async throws -> T {
        guard networkMonitor.isConnected else {
            throw NetworkError.noConnection
        }
        
        let request = try requestBuilder.buildRequest(from: endpoint)
        
        Logger.debug("Making request: \(request.httpMethod ?? "") \(request.url?.absoluteString ?? "")")
        
        do {
            let (data, response) = try await session.data(for: request)
            
            guard let httpResponse = response as? HTTPURLResponse else {
                throw NetworkError.invalidResponse
            }
            
            Logger.debug("Response status code: \(httpResponse.statusCode)")
            
            guard (200...299).contains(httpResponse.statusCode) else {
                let errorMessage = try? JSONDecoder().decode([String: String].self, from: data)
                throw NetworkError.httpError(
                    statusCode: httpResponse.statusCode,
                    message: errorMessage?["message"]
                )
            }
            
            guard !data.isEmpty else {
                throw NetworkError.noData
            }
            
            do {
                let decoder = JSONDecoder()
                decoder.keyDecodingStrategy = .convertFromSnakeCase
                let decoded = try decoder.decode(T.self, from: data)
                return decoded
            } catch {
                Logger.error("Decoding error", error: error)
                throw NetworkError.decodingError(error)
            }
        } catch let error as NetworkError {
            throw error
        } catch {
            if (error as NSError).code == NSURLErrorTimedOut {
                throw NetworkError.timeout
            }
            Logger.error("Network request failed", error: error)
            throw NetworkError.serverError
        }
    }
    
    func request(_ endpoint: APIEndpoint) async throws {
        guard networkMonitor.isConnected else {
            throw NetworkError.noConnection
        }
        
        let request = try requestBuilder.buildRequest(from: endpoint)
        
        Logger.debug("Making request: \(request.httpMethod ?? "") \(request.url?.absoluteString ?? "")")
        
        let (_, response) = try await session.data(for: request)
        
        guard let httpResponse = response as? HTTPURLResponse else {
            throw NetworkError.invalidResponse
        }
        
        guard (200...299).contains(httpResponse.statusCode) else {
            throw NetworkError.httpError(statusCode: httpResponse.statusCode, message: nil)
        }
    }
}

