//
//  Router.swift
//  touchdown
//
//  Created by Norman Arauz on 3/3/25.
//

import SwiftUI

protocol Router {
    associatedtype Route
    
    var navigationPath: NavigationPath { get set }
    func process(route: Route)
    func pop()
}

protocol AppRouter: Router where Route == AppTransition {
    
}
