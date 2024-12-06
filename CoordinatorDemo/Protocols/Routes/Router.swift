//
//  Router.swift
//  CoordinatorDemo
//
//  Created by Norman Arauz on 31/10/24.
//
import UIKit

protocol Router: AnyObject {
    associatedtype Route
    
    var navigationController: UINavigationController { get set }
    func process(route: Route)
    func exit()
}

protocol AppRouter: Router where Route == AppTransition {
    
}

protocol HomeRouter: Router where Route == HomeTransition {
    
}
