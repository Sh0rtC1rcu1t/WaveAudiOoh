import Foundation
import AVFoundation

public enum WaveImportExportError: Error, LocalizedError {
    case unsupportedExport
    case cannotCreateBuffer

    public var errorDescription: String? {
        switch self {
        case .unsupportedExport: "This export format is not available on this device."
        case .cannotCreateBuffer: "The audio buffer could not be created."
        }
    }
}

public struct WaveImportExportService: Sendable {
    public init() {}

    public func importedClip(from url: URL) async throws -> WaveClip {
        let asset = AVURLAsset(url: url)
        let cmDuration = try await asset.load(.duration)
        let duration = CMTimeGetSeconds(cmDuration)
        return WaveClip(name: url.deletingPathExtension().lastPathComponent, fileURL: url, duration: duration)
    }

    public func exportCAFToM4A(inputURL: URL, outputURL: URL) async throws -> URL {
        let asset = AVURLAsset(url: inputURL)
        guard let exportSession = AVAssetExportSession(asset: asset, presetName: AVAssetExportPresetAppleM4A) else {
            throw WaveImportExportError.unsupportedExport
        }
        exportSession.outputURL = outputURL
        exportSession.outputFileType = .m4a
        await exportSession.export()
        if let error = exportSession.error { throw error }
        return outputURL
    }
}
