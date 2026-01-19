//
//  AppDelegate.swift
//  Pulse
//
//  Created by David Wells on 1/19/26.
//

import UIKit
import UserNotifications

class AppDelegate: NSObject, UIApplicationDelegate {
    
    func application(
        _ application: UIApplication,
        didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]? = nil
    ) -> Bool {
        
        // We'll add CallKit setup here later
        // We'll add background task registration here later
        
        // Request notification permissions
        requestNotificationPermissions()
        
        return true
    }
    
    // MARK: - Notifications
    
    private func requestNotificationPermissions() {
        UNUserNotificationCenter.current().requestAuthorization(
            options: [.alert, .badge, .sound]
        ) { granted, error in
            if let error {
                print("❌ Notification permission error: \(error)")
            } else {
                print("✅ Notification permission granted: \(granted)")
            }
        }
        
        // Register for remote notifications (push)
        DispatchQueue.main.async {
            UIApplication.shared.registerForRemoteNotifications()
        }
    }
    
    // MARK: - Push Notification Callbacks
    
    func application(
        _ application: UIApplication,
        didRegisterForRemoteNotificationsWithDeviceToken deviceToken: Data
    ) {
        // Convert token to string for sending to your server
        let token = deviceToken.map { String(format: "%02.2hhx", $0) }.joined()
        print("📱 Device push token: \(token)")
        
        // In a real app, send this to your backend
        // PushNotificationService.shared.registerToken(token)
    }
    
    func application(
        _ application: UIApplication,
        didFailToRegisterForRemoteNotificationsWithError error: Error
    ) {
        print("❌ Failed to register for push notifications: \(error)")
    }
}
