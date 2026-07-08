import Foundation
import AVFoundation
import UniformTypeIdentifiers

public enum WaveAudioFormat: String, CaseIterable, Identifiable, Codable, Sendable {
    case wav, aiff, caf, m4a, mp3, flac
    public var id: String { rawValue }

    public var fileExtension: String { rawValue }

    public var utType: UTType {
        switch self {
        case .wav: return .wav
        case .aiff: return .aiff
        case .caf: return UTType(filenameExtension: "caf") ?? .audio
        case .m4a: return UTType(filenameExtension: "m4a") ?? .mpeg4Audio
        case .mp3: return .mp3
        case .flac: return UTType(filenameExtension: "flac") ?? .audio
        }
    }
}

public struct WaveClip: Identifiable, Hashable, Codable, Sendable {
    public let id: UUID
    public var name: String
    public var fileURL: URL?
    public var duration: TimeInterval
    public var gain: Float
    public var pan: Float
    public var startTime: TimeInterval
    public var colorToken: String

    public init(id: UUID = UUID(), name: String, fileURL: URL? = nil, duration: TimeInterval = 0, gain: Float = 1, pan: Float = 0, startTime: TimeInterval = 0, colorToken: String = "aqua") {
        self.id = id
        self.name = name
        self.fileURL = fileURL
        self.duration = duration
        self.gain = gain
        self.pan = pan
        self.startTime = startTime
        self.colorToken = colorToken
    }
}

public struct WaveProject: Identifiable, Codable, Sendable {
    public let id: UUID
    public var title: String
    public var sampleRate: Double
    public var bitDepth: Int
    public var clips: [WaveClip]
    public var createdAt: Date
    public var modifiedAt: Date

    public init(id: UUID = UUID(), title: String = "Untitled Wave", sampleRate: Double = 48_000, bitDepth: Int = 24, clips: [WaveClip] = []) {
        self.id = id
        self.title = title
        self.sampleRate = sampleRate
        self.bitDepth = bitDepth
        self.clips = clips
        self.createdAt = Date()
        self.modifiedAt = Date()
    }
}
