//
//  touchdownApp.swift
//  touchdown
//
//  Created by Norman Arauz on 4/1/25.
//

import SwiftUI

@main
struct touchdownApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(Shop())
        }
    }
}
