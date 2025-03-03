//
//  touchdownApp.swift
//  touchdown
//
//  Created by Norman Arauz on 4/1/25.
//

import SwiftUI

@main
struct touchdownApp: App {
    
    @StateObject private var appCoordinator: AppCoordinator = .init()
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(appCoordinator)
        }
    }
}
