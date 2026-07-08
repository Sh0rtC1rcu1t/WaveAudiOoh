import SwiftUI
import AVFoundation

public struct WaveAudiOohRootView: View {
    @State private var audio = WaveAudioEngine()
    @State private var project = WaveProject(title: "WaveAudiOoh Session")
    @State private var selectedPanel: StudioPanel = .record

    public init() {}

    public var body: some View {
        NavigationSplitView {
            List(StudioPanel.allCases, selection: $selectedPanel) { panel in
                Label(panel.title, systemImage: panel.symbol)
                    .tag(panel)
            }
            .navigationTitle("WaveAudiOoh!")
        } detail: {
            ZStack {
                SeaGlassAnimatedBackground()
                VStack(spacing: 18) {
                    HeaderBar(project: project, audio: audio)
                    switch selectedPanel {
                    case .record: RecordingDeck(audio: audio, project: $project)
                    case .edit: WaveEditorView(project: $project)
                    case .spatial: SpatialStudioView()
                    case .export: ExportDeck(project: project)
                    case .assets: AssetRackView()
                    }
                }
                .padding()
            }
        }
    }
}

public enum StudioPanel: String, CaseIterable, Identifiable {
    case record, edit, spatial, export, assets
    public var id: String { rawValue }
    var title: String {
        switch self {
        case .record: "Record"
        case .edit: "Wave Editor"
        case .spatial: "Spatial Studio"
        case .export: "Import / Export"
        case .assets: "Asset Rack"
        }
    }
    var symbol: String {
        switch self {
        case .record: "mic.circle.fill"
        case .edit: "waveform.path.ecg.rectangle"
        case .spatial: "cube.transparent"
        case .export: "square.and.arrow.up.on.square"
        case .assets: "shippingbox.circle.fill"
        }
    }
}

struct HeaderBar: View {
    let project: WaveProject
    let audio: WaveAudioEngine
    var body: some View {
        HStack {
            VStack(alignment: .leading) {
                Text(project.title).font(.largeTitle.bold())
                Text("48 kHz · 24-bit · Mobile Podcast Studio")
                    .foregroundStyle(.secondary)
            }
            Spacer()
            LevelOrb(level: audio.inputLevel)
        }
        .seaGlassPanel()
    }
}

public struct SeaGlassAnimatedBackground: View {
    public init() {}
    public var body: some View {
        LinearGradient(colors: [.black, .blue.opacity(0.45), Color.cyan.opacity(0.18)], startPoint: .top, endPoint: .bottom)
            .ignoresSafeArea()
            .overlay {
                TimelineView(.animation) { timeline in
                    Canvas { context, size in
                        let t = timeline.date.timeIntervalSinceReferenceDate
                        for i in 0..<9 {
                            let x = size.width * (0.12 + 0.1 * CGFloat(i))
                            let y = size.height * (0.45 + 0.18 * sin(t + Double(i)))
                            context.fill(Path(ellipseIn: CGRect(x: x, y: y, width: 120, height: 120)), with: .color(Color.cyan.opacity(0.08)))
                        }
                    }
                }
            }
    }
}
