import SwiftUI

public struct ExportDeck: View {
    let project: WaveProject
    @State private var selectedFormat: WaveAudioFormat = .m4a

    public init(project: WaveProject) { self.project = project }

    public var body: some View {
        VStack(alignment: .leading, spacing: 18) {
            Text("Import / Export Bay")
                .font(.title.bold())
            Picker("Format", selection: $selectedFormat) {
                ForEach(WaveAudioFormat.allCases) { format in
                    Text(format.rawValue.uppercased()).tag(format)
                }
            }
            .pickerStyle(.segmented)
            Grid(alignment: .leading, horizontalSpacing: 16, verticalSpacing: 12) {
                GridRow { Text("Accepted uploads").bold(); Text("WAV, AIFF, CAF, M4A, MP3, FLAC") }
                GridRow { Text("Downloads").bold(); Text("M4A production master now; WAV/AIFF/FLAC mixer hooks included") }
                GridRow { Text("Podcast ready").bold(); Text("Episode master, teaser cut, stem bundle, show notes asset pack") }
            }
            Button("Export \(selectedFormat.rawValue.uppercased())", systemImage: "square.and.arrow.up") {}
                .buttonStyle(.borderedProminent)
        }
        .seaGlassPanel()
    }
}

public struct AssetRackView: View {
    public init() {}
    public var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Studio Asset Rack")
                .font(.title.bold())
            ForEach(["Voice Chain Presets", "Intro / Outro Beds", "Stingers", "Loop Packs", "Room Tone", "IR Reverbs", "PBR Mic Models", "SeaGlass UI Textures"], id: \.self) { item in
                Label(item, systemImage: "sparkles.rectangle.stack")
                    .padding(10)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(.thinMaterial, in: RoundedRectangle(cornerRadius: 16))
            }
        }
        .seaGlassPanel()
    }
}
