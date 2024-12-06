//
//  HomeCoordinator.swift
//  CoordinatorDemo
//
//  Created by Norman Arauz on 31/10/24.
//

import SwiftUI

final class HomeCoordinator<R: AppRouter> {
    
    private let router: R
    
    lazy var primaryViewController: UIViewController = {
        UIHostingController(rootView: HomeView(router: self))
    }()
    
    lazy var informationViewController: UIViewController = {
        UIHostingController(rootView: EmptyView().background(Color.red))
    }()
    
    init(router: R) {
        self.router = router
    }
}

extension HomeCoordinator: HomeRouter {
    var navigationController: UINavigationController {
        get { router.navigationController }
        set { router.navigationController = newValue }
    }
    
    func process(route: HomeTransition) {
        switch route {
        case .showInformation:
            navigationController.pushViewController(informationViewController, animated: true)
        }
    }
    
    func exit() {
        navigationController.popViewController(animated: true)
    }
}

extension HomeCoordinator: Coordinator {
    func start() {
        navigationController.pushViewController(primaryViewController, animated: true)
    }
}
