import Foundation
import AVFoundation
import Observation

@MainActor
@Observable
public final class WaveAudioEngine {
    public private(set) var isRecording = false
    public private(set) var isPlaying = false
    public private(set) var inputLevel: Float = 0
    public private(set) var currentRecordingURL: URL?
    public var inputGain: Float = 1.0
    public var monitorEnabled = false

    private let engine = AVAudioEngine()
    private var recorder: AVAudioRecorder?
    private var levelTimer: Timer?

    public init() {}

    public func configureSession() throws {
        #if os(iOS) || os(tvOS) || os(visionOS)
        let session = AVAudioSession.sharedInstance()
        try session.setCategory(.playAndRecord, mode: .spokenAudio, options: [.allowBluetooth, .allowBluetoothA2DP, .defaultToSpeaker, .mixWithOthers])
        try session.setPreferredSampleRate(48_000)
        try session.setPreferredIOBufferDuration(0.005)
        try session.setActive(true)
        #endif
    }

    public func startRecording(projectTitle: String = "WaveAudiOoh Take") throws {
        try configureSession()
        let url = FileManager.default.temporaryDirectory
            .appendingPathComponent(projectTitle.replacingOccurrences(of: " ", with: "_"))
            .appendingPathExtension("caf")

        let settings: [String: Any] = [
            AVFormatIDKey: kAudioFormatAppleLossless,
            AVSampleRateKey: 48_000,
            AVNumberOfChannelsKey: 2,
            AVEncoderAudioQualityKey: AVAudioQuality.max.rawValue
        ]

        let recorder = try AVAudioRecorder(url: url, settings: settings)
        recorder.isMeteringEnabled = true
        recorder.record()
        self.recorder = recorder
        self.currentRecordingURL = url
        self.isRecording = true
        startMeters()
    }

    public func stopRecording() {
        recorder?.stop()
        recorder = nil
        isRecording = false
        stopMeters()
    }

    public func startPlayback(url: URL) throws {
        let player = try AVAudioPlayer(contentsOf: url)
        PlaybackBox.shared.player = player
        player.prepareToPlay()
        player.play()
        isPlaying = true
    }

    public func stopPlayback() {
        PlaybackBox.shared.player?.stop()
        PlaybackBox.shared.player = nil
        isPlaying = false
    }

    private func startMeters() {
        levelTimer?.invalidate()
        levelTimer = Timer.scheduledTimer(withTimeInterval: 0.05, repeats: true) { [weak self] _ in
            guard let self else { return }
            Task { @MainActor in
                self.recorder?.updateMeters()
                let power = self.recorder?.averagePower(forChannel: 0) ?? -80
                self.inputLevel = max(0, min(1, (power + 80) / 80))
            }
        }
    }

    private func stopMeters() {
        levelTimer?.invalidate()
        levelTimer = nil
        inputLevel = 0
    }
}

private final class PlaybackBox: @unchecked Sendable {
    static let shared = PlaybackBox()
    var player: AVAudioPlayer?
}
