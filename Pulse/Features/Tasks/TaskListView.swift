//
//  TaskListView.swift
//  Pulse
//
//  Created by David Wells on 1/19/26.
//

import SwiftUI
import PulseCore

struct TaskListView: View {
    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {
                Image(systemName: "checklist")
                    .font(.system(size: 60))
                    .foregroundStyle(.secondary)
                
                Text("Tasks")
                    .font(.title)
                
                Text("Your tasks will appear here")
                    .foregroundStyle(.secondary)
            }
            .navigationTitle("Tasks")
        }
    }
}

#Preview {
    TaskListView()
}
