//
//  DictationCoordinatorEmptyResultTests.swift
//  oraTests
//
//  An empty transcript from a real recording must be surfaced (pill +
//  history entry kept as failed), not dropped silently — it used to
//  vanish with no paste, no pill and no History row. Only sub-second
//  taps stay silent.
//

import Testing
@testable import ora

@MainActor
struct DictationCoordinatorEmptyResultTests {

    @Test("sub-second recordings stay silent when empty")
    func shortIsSilent() {
        #expect(!DictationCoordinator.mustKeepRecording(durationSeconds: 0.3))
        #expect(!DictationCoordinator.mustKeepRecording(durationSeconds: 0.99))
    }

    @Test("recordings of a second or more are surfaced when empty")
    func realRecordingIsSurfaced() {
        #expect(DictationCoordinator.mustKeepRecording(durationSeconds: 1.0))
        #expect(DictationCoordinator.mustKeepRecording(durationSeconds: 2.0))
        #expect(DictationCoordinator.mustKeepRecording(durationSeconds: 55))
    }

    @Test("pill text fits the 32-char pill and mentions History only when saved")
    func message() {
        let saved = DictationCoordinator.noSpeechMessage(savedToHistory: true)
        let unsaved = DictationCoordinator.noSpeechMessage(savedToHistory: false)
        #expect(saved.count <= 32)
        #expect(unsaved.count <= 32)
        #expect(saved.contains("History"))
        #expect(!unsaved.contains("History"))
    }
}
