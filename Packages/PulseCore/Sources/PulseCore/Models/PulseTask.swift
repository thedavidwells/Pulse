//
//  PulseTask.swift
//  PulseCore
//
//  Created by David Wells on 1/19/26.
//

import Foundation

public struct PulseTask: Identifiable, Codable, Hashable, Sendable {
    public let id: String
    public var title: String
    public var description: String?
    public var isCompleted: Bool
    public var priority: Priority
    public var dueDate: Date?
    public var assigneeID: String?
    public let createdAt: Date
    public var updatedAt: Date
    
    public enum Priority: String, Codable, CaseIterable, Sendable {
        case low
        case medium
        case high
        case urgent
    }
    
    public init(
        id: String = UUID().uuidString,
        title: String,
        description: String? = nil,
        isCompleted: Bool = false,
        priority: Priority = .medium,
        dueDate: Date? = nil,
        assigneeID: String? = nil,
        createdAt: Date = .now,
        updatedAt: Date = .now
    ) {
        self.id = id
        self.title = title
        self.description = description
        self.isCompleted = isCompleted
        self.priority = priority
        self.dueDate = dueDate
        self.assigneeID = assigneeID
        self.createdAt = createdAt
        self.updatedAt = updatedAt
    }
}
