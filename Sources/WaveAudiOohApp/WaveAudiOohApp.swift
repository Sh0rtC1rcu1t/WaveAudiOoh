import SwiftUI
import WaveAudiOoh

@main
struct WaveAudiOohApp: App {
    var body: some Scene {
        WindowGroup {
            WaveAudiOohRootView()
        }
        #if os(macOS)
        .commands {
            CommandGroup(replacing: .newItem) { }
        }
        #endif
    }
}
