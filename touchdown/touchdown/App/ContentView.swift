//
//  ContentView.swift
//  touchdown
//
//  Created by Norman Arauz on 4/1/25.
//

import SwiftUI

struct ContentView: View {
    
    @EnvironmentObject private var appCoordinator: AppCoordinator
    
    var body: some View {
        NavigationStack(path: $appCoordinator.navigationPath) {
            appCoordinator.associatedView
                .navigationDestination(for: AppTransition.self) {
                    appCoordinator.build(for: $0)
                }
        }
    }
}
