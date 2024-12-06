//
//  AppTransition.swift
//  CoordinatorDemo
//
//  Created by Norman Arauz on 31/10/24.
//

enum AppTransition {
    case showHomeScreen
    
    var hasState: Bool {
        false
    }
    
    func coordinator<R: AppRouter>(for router: R) -> Coordinator {
        switch self {
        case .showHomeScreen: HomeCoordinator(router: router)
        }
    }
}

extension AppTransition: Hashable {
    
}
