//
//  CallService.swift
//  PulseServices
//
//  Created by David Wells on 1/19/26.
//

import Foundation
import CallKit
import PulseCore
import AVFoundation

/// Manages CallKit integration for VoIP calls.
///
/// This service wraps CXProvider and CXCallController to provide a clean
/// async/await API for making and receiving calls.
public final class CallService: NSObject, Sendable {
    
    // MARK: - Singleton
    
    /// Shared instance. CallKit requires a single provider per app.
    public static let shared = CallService()
    
    // MARK: - CallKit Components
    
    /// Receives system events (user answered, user muted, etc.)
    private let provider: CXProvider
    
    /// Sends requests to the system (start call, end call, etc.)
    private let callController = CXCallController()
    
    // MARK: - State
    
    /// Currently active calls, keyed by UUID
    private let activeCalls = ActiveCallsStorage()
    
    // MARK: - Initialization
    
    private override init() {
        // Configure how our calls appear in the system
        let configuration = CXProviderConfiguration()
        configuration.supportsVideo = false
        configuration.maximumCallsPerCallGroup = 1
        configuration.maximumCallGroups = 1
        configuration.supportedHandleTypes = [.generic]
        
        // App icon appears on the call screen (optional)
        // configuration.iconTemplateImageData = UIImage(named: "CallIcon")?.pngData()
        
        self.provider = CXProvider(configuration: configuration)
        
        super.init()
        
        // Set ourselves as the delegate to receive callbacks
        provider.setDelegate(self, queue: nil) // nil = main queue
    }
    
    // MARK: - Public API: Outgoing Calls
    
    /// Starts an outgoing call to a team member.
    /// - Parameters:
    ///   - teamMember: The person to call
    /// - Returns: The UUID of the new call
    @MainActor
    public func startCall(to teamMember: TeamMember) async throws -> UUID {
        let callID = UUID()
        
        // Create a "handle" — this identifies who we're calling
        let handle = CXHandle(type: .generic, value: teamMember.id)
        
        // Create the "start call" action
        let startCallAction = CXStartCallAction(call: callID, handle: handle)
        startCallAction.isVideo = false
        startCallAction.contactIdentifier = teamMember.name
        
        // Wrap in a transaction and send to system
        let transaction = CXTransaction(action: startCallAction)
        
        try await callController.request(transaction)
        
        // Track this call
        await activeCalls.add(
            ActiveCall(
                id: callID,
                participantID: teamMember.id,
                participantName: teamMember.name,
                direction: .outgoing,
                state: .connecting
            )
        )
        
        return callID
    }
    
    // MARK: - Public API: Incoming Calls
    
    /// Reports an incoming call to the system.
    /// This triggers the native incoming call UI.
    /// - Parameters:
    ///   - teamMember: The person calling
    /// - Returns: The UUID of the incoming call
    @MainActor
    public func reportIncomingCall(from teamMember: TeamMember) async throws -> UUID {
        let callID = UUID()
        
        // Build the call update with caller info
        let update = CXCallUpdate()
        update.remoteHandle = CXHandle(type: .generic, value: teamMember.id)
        update.localizedCallerName = teamMember.name
        update.hasVideo = false
        update.supportsGrouping = false
        update.supportsUngrouping = false
        update.supportsHolding = true
        update.supportsDTMF = false
        
        // Report to the system — this shows the incoming call UI
        try await provider.reportNewIncomingCall(with: callID, update: update)
        
        // Track this call
        await activeCalls.add(
            ActiveCall(
                id: callID,
                participantID: teamMember.id,
                participantName: teamMember.name,
                direction: .incoming,
                state: .ringing
            )
        )
        
        return callID
    }
    
    // MARK: - Public API: End Call
    
    /// Ends an active call.
    /// - Parameter callID: The UUID of the call to end
    @MainActor
    public func endCall(_ callID: UUID) async throws {
        let endCallAction = CXEndCallAction(call: callID)
        let transaction = CXTransaction(action: endCallAction)
        
        try await callController.request(transaction)
    }
    
    // MARK: - Public API: Call State
    
    /// Returns all currently active calls.
    public func getActiveCalls() async -> [ActiveCall] {
        await activeCalls.getAll()
    }
    
    /// Returns a specific call by ID.
    public func getCall(_ id: UUID) async -> ActiveCall? {
        await activeCalls.get(id)
    }
}

// MARK: - CXProviderDelegate

extension CallService: CXProviderDelegate {
    
    /// Called when the provider is reset (e.g., system needs to clear calls)
    public func providerDidReset(_ provider: CXProvider) {
        // Clear all active calls
        Task {
            for call in await activeCalls.getAll() {
                await activeCalls.remove(call.id)
            }
        }
    }
    
    /// Called when the user answers an incoming call
    public func provider(_ provider: CXProvider, perform action: CXAnswerCallAction) {
        let callID = action.callUUID
        
        Task {
            await activeCalls.updateState(callID, to: .active)
            
            // Here you would:
            // 1. Configure your audio session
            // 2. Connect to your VoIP backend
            // 3. Start sending/receiving audio
            
            configureAudioSession()
        }
        
        // Tell the system we handled it
        action.fulfill()
    }
    
    /// Called when a call should end (user hung up, or other party hung up)
    public func provider(_ provider: CXProvider, perform action: CXEndCallAction) {
        let callID = action.callUUID
        
        Task {
            await activeCalls.updateState(callID, to: .ended)
            await activeCalls.remove(callID)
            
            // Here you would:
            // 1. Disconnect from VoIP backend
            // 2. Clean up audio session
        }
        
        action.fulfill()
    }
    
    /// Called when the user starts an outgoing call
    public func provider(_ provider: CXProvider, perform action: CXStartCallAction) {
        let callID = action.callUUID
        
        Task {
            // Configure audio before connecting
            configureAudioSession()
            
            // Tell the system the call is connecting
            provider.reportOutgoingCall(with: callID, startedConnectingAt: Date())
            
            // Simulate connection delay (in real app, this is when VoIP connects)
            try? await Task.sleep(for: .seconds(1))
            
            // Tell the system the call is connected
            provider.reportOutgoingCall(with: callID, connectedAt: Date())
            
            await activeCalls.updateState(callID, to: .active)
        }
        
        action.fulfill()
    }
    
    /// Called when the user mutes/unmutes
    public func provider(_ provider: CXProvider, perform action: CXSetMutedCallAction) {
        // Handle mute state change
        let isMuted = action.isMuted
        print("📞 Mute toggled: \(isMuted)")
        
        // Here you would mute your audio stream
        
        action.fulfill()
    }
    
    /// Called when the user puts call on hold
    public func provider(_ provider: CXProvider, perform action: CXSetHeldCallAction) {
        let isOnHold = action.isOnHold
        print("📞 Hold toggled: \(isOnHold)")
        
        // Here you would pause audio stream
        
        action.fulfill()
    }
    
    // MARK: - Audio Session
    
    private func configureAudioSession() {
        do {
            let audioSession = AVAudioSession.sharedInstance()
            try audioSession.setCategory(.playAndRecord, mode: .voiceChat)
            try audioSession.setActive(true)
        } catch {
            print("❌ Failed to configure audio session: \(error)")
        }
    }
}
