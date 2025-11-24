//
//  HomeCoordinator.swift
//  iOS-boilerplate-code
//
//  Created by Umakant Patil on 24/11/25.
//

import UIKit

final class HomeCoordinator: Coordinator {
    var childCoordinators: [Coordinator] = []
    var navigationController: UINavigationController
    
    private let requestBuilder: RequestBuilder
    private let apiClient: APIClient
    
    init(navigationController: UINavigationController) {
        self.navigationController = navigationController
        self.requestBuilder = RequestBuilder(baseURL: Constants.API.baseURL)
        self.apiClient = APIClient(requestBuilder: requestBuilder)
    }
    
    func start() {
        let viewModel = HomeViewModel(apiClient: apiClient)
        let viewController = HomeViewController(viewModel: viewModel)
        viewController.coordinator = self
        navigationController.setViewControllers([viewController], animated: false)
    }
    
    func navigateToLogin() {
        Logger.info("Navigate to login - implement as needed")
    }
}

