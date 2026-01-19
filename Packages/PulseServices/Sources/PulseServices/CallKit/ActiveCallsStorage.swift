//
//  ActiveCallsStorage.swift
//  PulseServices
//
//  Created by David Wells on 1/19/26.
//

import Foundation

/// Thread-safe storage for active calls.
/// Uses Swift's actor model for safe concurrent access.
actor ActiveCallsStorage {
    private var calls: [UUID: ActiveCall] = [:]
    
    func add(_ call: ActiveCall) {
        calls[call.id] = call
    }
    
    func remove(_ id: UUID) {
        calls.removeValue(forKey: id)
    }
    
    func get(_ id: UUID) -> ActiveCall? {
        calls[id]
    }
    
    func getAll() -> [ActiveCall] {
        Array(calls.values)
    }
    
    func updateState(_ id: UUID, to state: ActiveCall.State) {
        calls[id]?.state = state
    }
}
