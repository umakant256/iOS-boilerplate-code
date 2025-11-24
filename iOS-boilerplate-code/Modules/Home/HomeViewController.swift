//
//  HomeViewController.swift
//  iOS-boilerplate-code
//
//  Created by Umakant Patil on 24/11/25.
//

import UIKit

final class HomeViewController: BaseViewController {
    
    private let viewModel: HomeViewModel
    weak var coordinator: HomeCoordinator?
    
    private let titleLabel: UILabel = {
        let label = UILabel()
        label.text = "Welcome Home"
        label.font = .systemFont(ofSize: 28, weight: .bold)
        label.textAlignment = .center
        return label
    }()
    
    private let userInfoLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 16)
        label.textAlignment = .center
        label.numberOfLines = 0
        label.text = "Loading user information..."
        return label
    }()
    
    private let logoutButton: PrimaryButton = {
        let button = PrimaryButton(type: .system)
        button.setTitle("Logout", for: .normal)
        return button
    }()
    
    init(viewModel: HomeViewModel) {
        self.viewModel = viewModel
        super.init(nibName: nil, bundle: nil)
        viewModel.delegate = self
        viewModel.coordinator = coordinator
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupActions()
        viewModel.loadUser()
    }
    
    private func setupUI() {
        view.addSubviews(titleLabel, userInfoLabel, logoutButton)
        
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        userInfoLabel.translatesAutoresizingMaskIntoConstraints = false
        logoutButton.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            titleLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 40),
            titleLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            titleLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            
            userInfoLabel.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 40),
            userInfoLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            userInfoLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            
            logoutButton.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -40),
            logoutButton.centerXAnchor.constraint(equalTo: view.centerXAnchor)
        ])
    }
    
    private func setupActions() {
        logoutButton.addTarget(self, action: #selector(logoutTapped), for: .touchUpInside)
    }
    
    @objc private func logoutTapped() {
        showConfirmation(
            title: "Logout",
            message: "Are you sure you want to logout?",
            onConfirm: { [weak self] in
                self?.viewModel.logout()
            }
        )
    }
}

extension HomeViewController: HomeViewModelDelegate {
    func didUpdateUser(_ user: User?) {
        guard let user = user else { return }
        userInfoLabel.text = """
        Email: \(user.email)
        Name: \(user.name ?? "N/A")
        ID: \(user.id)
        """
    }
    
    func didEncounterError(_ error: AppError) {
        showError(error)
        showToast(message: error.errorDescription ?? "An error occurred")
    }
    
    func isLoading(_ loading: Bool) {
        if loading {
            showLoading()
        } else {
            hideLoading()
        }
    }
}

