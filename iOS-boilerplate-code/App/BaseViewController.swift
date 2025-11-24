//
//  BaseViewController.swift
//  iOS-boilerplate-code
//
//  Created by Umakant Patil on 24/11/25.
//

import UIKit

class BaseViewController: UIViewController {
    
    private var loadingOverlay: LoadingOverlay?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
    }
    
    private func setupUI() {
        view.backgroundColor = .systemBackground
    }
    
    func showLoading() {
        DispatchQueue.main.async { [weak self] in
            guard let self = self else { return }
            if self.loadingOverlay == nil {
                self.loadingOverlay = LoadingOverlay()
            }
            self.loadingOverlay?.show(on: self.view)
        }
    }
    
    func hideLoading() {
        DispatchQueue.main.async { [weak self] in
            self?.loadingOverlay?.hide()
        }
    }
    
    func showToast(message: String, duration: TimeInterval = 2.0) {
        DispatchQueue.main.async { [weak self] in
            guard let self = self else { return }
            ToastView.show(message: message, duration: duration, in: self.view)
        }
    }
}

