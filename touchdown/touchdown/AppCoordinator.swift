//
//  AppCoordinator.swift
//  touchdown
//
//  Created by Norman Arauz on 3/3/25.
//

import SwiftUI

final class AppCoordinator: Coordinator {
    
    @Published var navigationPath: NavigationPath = .init()
    
    lazy var associatedView: SomeView = build(for: .showHome)
    
    private var homeView: some View {
        HomeView(shop: Shop())
    }
    
    @ViewBuilder
    func build(for route: AppTransition) -> some View {
        switch route {
            case .showHome: homeView
            case .showDetail (let product): ProductDetailView(product: product)
        }
    }
    
    
    func start() { }
}

extension AppCoordinator: Router {
    
    func process(route: AppTransition) {
        navigationPath.append(route)
    }
    
    func pop() {
        navigationPath.removeLast()
    }
    
    func popToRoot() {
        navigationPath.removeLast(navigationPath.count)
    }
}
