//
//  TeamMember.swift
//  PulseCore
//
//  Created by David Wells on 1/19/26.
//

import Foundation

public struct TeamMember: Identifiable, Codable, Hashable, Sendable {
    public let id: String
    public let name: String
    public let email: String
    public let avatarURL: URL?
    public let status: Status
    public let role: String
    
    public enum Status: String, Codable, Sendable {
        case available
        case busy
        case away
        case offline
    }
    
    public init(
        id: String,
        name: String,
        email: String,
        avatarURL: URL? = nil,
        status: Status,
        role: String
    ) {
        self.id = id
        self.name = name
        self.email = email
        self.avatarURL = avatarURL
        self.status = status
        self.role = role
    }
}
