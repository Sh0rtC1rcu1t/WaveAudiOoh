import Foundation
import AVFoundation

public enum WaveformAnalyzer {
    public static func samples(from url: URL, targetCount: Int = 512) throws -> [Float] {
        let file = try AVAudioFile(forReading: url)
        let frameCount = AVAudioFrameCount(file.length)
        guard let buffer = AVAudioPCMBuffer(pcmFormat: file.processingFormat, frameCapacity: frameCount) else { return [] }
        try file.read(into: buffer)
        guard let channel = buffer.floatChannelData?[0] else { return [] }
        let length = Int(buffer.frameLength)
        guard length > 0, targetCount > 0 else { return [] }
        let step = max(1, length / targetCount)
        var result: [Float] = []
        result.reserveCapacity(targetCount)
        for index in stride(from: 0, to: length, by: step) {
            let end = min(index + step, length)
            var peak: Float = 0
            for sampleIndex in index..<end {
                peak = max(peak, abs(channel[sampleIndex]))
            }
            result.append(peak)
        }
        return result
    }
}
