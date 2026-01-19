//
//  SettingsView.swift
//  Pulse
//
//  Created by David Wells on 1/19/26.
//

import SwiftUI

struct SettingsView: View {
    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {
                Image(systemName: "gear")
                    .font(.system(size: 60))
                    .foregroundStyle(.secondary)
                
                Text("Settings")
                    .font(.title)
                
                Text("App settings will appear here")
                    .foregroundStyle(.secondary)
            }
            .navigationTitle("Settings")
        }
    }
}

#Preview {
    SettingsView()
}
