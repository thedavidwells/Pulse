//
//  PulseApp.swift
//  Pulse
//
//  Created by David Wells on 1/19/26.
//

import SwiftUI
import SwiftData
import PulseCore

@main
struct PulseApp: App {
    
    // MARK: - UIKit Integration
    
    /// Bridges UIApplicationDelegate for system integrations (push notifications, CallKit)
    @UIApplicationDelegateAdaptor(AppDelegate.self) var appDelegate
    
    // MARK: - SwiftData
    
    var sharedModelContainer: ModelContainer = {
        let schema = Schema([
            // We'll add SwiftData models here when we build persistence
        ])
        
        let modelConfiguration = ModelConfiguration(
            schema: schema,
            isStoredInMemoryOnly: false
        )
        
        do {
            return try ModelContainer(for: schema, configurations: [modelConfiguration])
        } catch {
            fatalError("❌ Could not create ModelContainer: \(error)")
        }
    }()
    
    // MARK: - Body
    
    var body: some Scene {
        WindowGroup {
            AppTabView()
        }
        .modelContainer(sharedModelContainer)
    }
}
