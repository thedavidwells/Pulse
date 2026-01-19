//
//  ActiveCall.swift
//  PulseServices
//
//  Created by David Wells on 1/19/26.
//

import Foundation

/// Represents a currently active call.
public struct ActiveCall: Identifiable, Sendable {
    public let id: UUID
    public let participantID: String
    public let participantName: String
    public let direction: Direction
    public var state: State
    public let startedAt: Date
    
    public enum Direction: String, Sendable {
        case incoming
        case outgoing
    }
    
    public enum State: String, Sendable {
        case ringing     // Incoming, not yet answered
        case connecting  // Outgoing, waiting for connection
        case active      // Call in progress
        case ended       // Call finished
    }
    
    public init(
        id: UUID,
        participantID: String,
        participantName: String,
        direction: Direction,
        state: State,
        startedAt: Date = .now
    ) {
        self.id = id
        self.participantID = participantID
        self.participantName = participantName
        self.direction = direction
        self.state = state
        self.startedAt = startedAt
    }
}
