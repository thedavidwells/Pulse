//
//  AppTabView.swift
//  Pulse
//
//  Created by David Wells on 1/19/26.
//

import SwiftUI

struct AppTabView: View {
    
    // MARK: - State
    
    @State private var selectedTab: Tab = .dashboard
    
    // MARK: - Tab Definition
    
    enum Tab: String, CaseIterable {
        case dashboard
        case tasks
        case calls
        case team
        case settings
        
        var title: String {
            rawValue.capitalized
        }
        
        var systemImage: String {
            switch self {
            case .dashboard: return "square.grid.2x2"
            case .tasks: return "checklist"
            case .calls: return "phone"
            case .team: return "person.3"
            case .settings: return "gear"
            }
        }
    }
    
    // MARK: - Body
    
    var body: some View {
        TabView(selection: $selectedTab) {
            DashboardView()
                .tabItem {
                    Label(Tab.dashboard.title, systemImage: Tab.dashboard.systemImage)
                }
                .tag(Tab.dashboard)
            
            TaskListView()
                .tabItem {
                    Label(Tab.tasks.title, systemImage: Tab.tasks.systemImage)
                }
                .tag(Tab.tasks)
            
            CallHistoryView()
                .tabItem {
                    Label(Tab.calls.title, systemImage: Tab.calls.systemImage)
                }
                .tag(Tab.calls)
            
            TeamListView()
                .tabItem {
                    Label(Tab.team.title, systemImage: Tab.team.systemImage)
                }
                .tag(Tab.team)
            
            SettingsView()
                .tabItem {
                    Label(Tab.settings.title, systemImage: Tab.settings.systemImage)
                }
                .tag(Tab.settings)
        }
    }
}

// MARK: - Preview

#Preview {
    AppTabView()
}
