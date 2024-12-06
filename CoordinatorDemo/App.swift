//
//  App.swift
//  CoordinatorDemo
//
//  Created by Norman Arauz on 31/10/24.
//

import SwiftUI

final class App {
    
    lazy var navigationController: UINavigationController = {
        UINavigationController()
    }()
    
    lazy var primaryViewController: UIViewController = {
        UIHostingController(rootView: EmptyView())
    }()
}

extension App: Coordinator {
    func start() {
        process(route: .showHomeScreen)
    }
}

extension App: AppRouter {
    
    func process(route: AppTransition) {
        let coordinator = route.coordinator(for: self)
        coordinator.start()
    }
    
    func exit() {
        navigationController.popToRootViewController(animated: true)
    }
}
