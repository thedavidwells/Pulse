//
//  TeamListView.swift
//  Pulse
//
//  Created by David Wells on 1/19/26.
//

import SwiftUI
import PulseCore

struct TeamListView: View {
    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {
                Image(systemName: "person.3")
                    .font(.system(size: 60))
                    .foregroundStyle(.secondary)
                
                Text("Team")
                    .font(.title)
                
                Text("Your teammates will appear here")
                    .foregroundStyle(.secondary)
            }
            .navigationTitle("Team")
        }
    }
}

#Preview {
    TeamListView()
}
