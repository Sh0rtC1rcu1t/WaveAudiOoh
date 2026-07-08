import SwiftUI

public struct WaveEditorView: View {
    @Binding var project: WaveProject

    public init(project: Binding<WaveProject>) { self._project = project }

    public var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Multitrack Wave Editor")
                .font(.title.bold())
            ScrollView {
                VStack(spacing: 14) {
                    ForEach(project.clips) { clip in
                        ClipLane(clip: clip)
                    }
                    if project.clips.isEmpty {
                        ContentUnavailableView("No clips yet", systemImage: "waveform.badge.plus", description: Text("Record a take or import audio to populate the timeline."))
                    }
                }
            }
            TransportBar()
        }
        .seaGlassPanel()
    }
}

struct ClipLane: View {
    let clip: WaveClip
    var body: some View {
        VStack(alignment: .leading) {
            HStack {
                Text(clip.name).font(.headline)
                Spacer()
                Text("Gain \(clip.gain, specifier: "%.1f") · Pan \(clip.pan, specifier: "%.1f")")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
            SyntheticWaveformView(seed: clip.id.uuidString.hashValue)
                .frame(height: 84)
        }
        .padding()
        .background(.thinMaterial, in: RoundedRectangle(cornerRadius: 22, style: .continuous))
    }
}

struct SyntheticWaveformView: View {
    let seed: Int
    var body: some View {
        GeometryReader { geo in
            Canvas { context, size in
                let mid = size.height / 2
                let bars = 96
                for i in 0..<bars {
                    let phase = Double(i + abs(seed % 41)) * 0.31
                    let amp = CGFloat(0.15 + 0.85 * abs(sin(phase)))
                    let h = max(4, amp * size.height)
                    let x = CGFloat(i) / CGFloat(bars) * size.width
                    let rect = CGRect(x: x, y: mid - h / 2, width: max(2, size.width / CGFloat(bars) * 0.56), height: h)
                    context.fill(Path(roundedRect: rect, cornerRadius: 4), with: .linearGradient(Gradient(colors: [Color.cyan.opacity(0.9), .white.opacity(0.35)]), startPoint: .zero, endPoint: CGPoint(x: 0, y: size.height)))
                }
            }
        }
    }
}

struct TransportBar: View {
    var body: some View {
        HStack(spacing: 20) {
            Button("Rewind", systemImage: "backward.fill") {}
            Button("Play", systemImage: "play.fill") {}
            Button("Split", systemImage: "scissors") {}
            Button("Fade", systemImage: "triangle.lefthalf.filled") {}
            Button("Normalize", systemImage: "wand.and.stars") {}
        }
        .buttonStyle(.bordered)
    }
}
