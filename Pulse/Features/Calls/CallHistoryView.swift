//
//  CallHistoryView.swift
//  Pulse
//
//  Created by David Wells on 1/19/26.
//

import SwiftUI
import PulseCore

struct CallHistoryView: View {
    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {
                Image(systemName: "phone")
                    .font(.system(size: 60))
                    .foregroundStyle(.secondary)
                
                Text("Calls")
                    .font(.title)
                
                Text("Your call history will appear here")
                    .foregroundStyle(.secondary)
            }
            .navigationTitle("Calls")
        }
    }
}

#Preview {
    CallHistoryView()
}
