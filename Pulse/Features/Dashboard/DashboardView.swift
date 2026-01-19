//
//  DashboardView.swift
//  Pulse
//
//  Created by David Wells on 1/19/26.
//

import SwiftUI
import PulseCore

struct DashboardView: View {
    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {
                Image(systemName: "square.grid.2x2")
                    .font(.system(size: 60))
                    .foregroundStyle(.secondary)
                
                Text("Dashboard")
                    .font(.title)
                
                Text("Your daily overview will appear here")
                    .foregroundStyle(.secondary)
            }
            .navigationTitle("Dashboard")
        }
    }
}

#Preview {
    DashboardView()
}
