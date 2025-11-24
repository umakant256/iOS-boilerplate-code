//
//  HomeViewModel.swift
//  iOS-boilerplate-code
//
//  Created by Umakant Patil on 24/11/25.
//

import Foundation
import UIKit

protocol HomeViewModelDelegate: AnyObject {
    func didUpdateUser(_ user: User?)
    func didEncounterError(_ error: AppError)
    func isLoading(_ loading: Bool)
}

class HomeViewModel {
    weak var delegate: HomeViewModelDelegate?
    weak var coordinator: HomeCoordinator?
    
    private let apiClient: APIClient
    private(set) var user: User?
    
    init(apiClient: APIClient) {
        self.apiClient = apiClient
    }
    
    func loadUser() {
        delegate?.isLoading(true)
        
        Task {
            do {
                guard let userId = AppStorage.shared.loadString(forKey: Constants.UserDefaults.userIdKey) else {
                    await MainActor.run {
                        self.delegate?.isLoading(false)
                        self.delegate?.didEncounterError(.validation("User ID not found"))
                    }
                    return
                }
                
                let endpoint = Endpoint.getUser(id: userId)
                let user: User = try await apiClient.request(endpoint, responseType: User.self)
                
                await MainActor.run {
                    self.user = user
                    self.delegate?.isLoading(false)
                    self.delegate?.didUpdateUser(user)
                }
            } catch let error as NetworkError {
                await MainActor.run {
                    self.delegate?.isLoading(false)
                    self.delegate?.didEncounterError(.network(error))
                }
            } catch {
                await MainActor.run {
                    self.delegate?.isLoading(false)
                    self.delegate?.didEncounterError(.unknown(error))
                }
            }
        }
    }
    
    func logout() {
        KeychainManager.shared.deleteToken()
        KeychainManager.shared.deleteRefreshToken()
        AppStorage.shared.clearAll()
        coordinator?.navigateToLogin()
    }
}

