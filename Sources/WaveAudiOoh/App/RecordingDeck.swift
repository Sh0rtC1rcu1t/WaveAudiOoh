import SwiftUI

public struct RecordingDeck: View {
    @Bindable var audio: WaveAudioEngine
    @Binding var project: WaveProject

    public init(audio: WaveAudioEngine, project: Binding<WaveProject>) {
        self.audio = audio
        self._project = project
    }

    public var body: some View {
        VStack(spacing: 20) {
            Text("RODE-style Mobile Podcast Capture")
                .font(.title2.bold())
            LevelMeter(level: audio.inputLevel)
            HStack(spacing: 16) {
                Button(audio.isRecording ? "Stop Recording" : "Record Take") {
                    if audio.isRecording {
                        audio.stopRecording()
                        if let url = audio.currentRecordingURL {
                            project.clips.append(WaveClip(name: "Take \(project.clips.count + 1)", fileURL: url, duration: 0))
                        }
                    } else {
                        try? audio.startRecording(projectTitle: "WaveAudiOoh_Take_\(project.clips.count + 1)")
                    }
                }
                .buttonStyle(.borderedProminent)

                Toggle("Monitor", isOn: $audio.monitorEnabled)
                    .toggleStyle(.switch)
            }
            InputStrip(audio: audio)
        }
        .seaGlassPanel()
    }
}

struct InputStrip: View {
    @Bindable var audio: WaveAudioEngine
    var body: some View {
        VStack(alignment: .leading) {
            Text("Input Gain")
            Slider(value: $audio.inputGain, in: 0...2)
            Text("Clip Guard · Low Cut · Voice Presence · De-Esser · Noise Gate")
                .font(.caption)
                .foregroundStyle(.secondary)
        }
    }
}

struct LevelMeter: View {
    let level: Float
    var body: some View {
        GeometryReader { geo in
            ZStack(alignment: .leading) {
                Capsule().fill(.white.opacity(0.12))
                Capsule().fill(SeaGlassDesignSystem.kelp).frame(width: geo.size.width * CGFloat(level))
            }
        }
        .frame(height: 22)
        .accessibilityLabel("Input level")
    }
}

struct LevelOrb: View {
    let level: Float
    var body: some View {
        Circle()
            .fill(SeaGlassDesignSystem.aqua)
            .frame(width: 54, height: 54)
            .scaleEffect(1 + CGFloat(level) * 0.12)
            .overlay(Image(systemName: "waveform").font(.title3))
            .shadow(color: Color.cyan.opacity(Double(level)), radius: 18)
    }
}
