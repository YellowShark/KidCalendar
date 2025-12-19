//
//  KidCalendarApp.swift
//  KidCalendar
//
//  Created by daniil.dobrodeev on 13.12.2025.
//

import SwiftUI

@main
struct KidCalendarApp: App {
    @StateObject private var container = AppContainer()
    
    var body: some Scene {
        WindowGroup {
            RootView()
                .environmentObject(container.appState)
                .environmentObject(container)
        }
    }
}
