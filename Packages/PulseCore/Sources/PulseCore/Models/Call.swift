//
//  Call.swift
//  PulseCore
//
//  Created by David Wells on 1/19/26.
//

import Foundation

public struct Call: Identifiable, Codable, Hashable, Sendable {
    public let id: UUID
    public let participantID: String
    public let participantName: String
    public let direction: Direction
    public let status: Status
    public let startedAt: Date
    public var endedAt: Date?
    
    public var duration: TimeInterval? {
        guard let endedAt else { return nil }
        return endedAt.timeIntervalSince(startedAt)
    }
    
    public enum Direction: String, Codable, Sendable {
        case incoming
        case outgoing
    }
    
    public enum Status: String, Codable, Sendable {
        case completed
        case missed
        case declined
    }
    
    public init(
        id: UUID = UUID(),
        participantID: String,
        participantName: String,
        direction: Direction,
        status: Status,
        startedAt: Date,
        endedAt: Date? = nil
    ) {
        self.id = id
        self.participantID = participantID
        self.participantName = participantName
        self.direction = direction
        self.status = status
        self.startedAt = startedAt
        self.endedAt = endedAt
    }
}
