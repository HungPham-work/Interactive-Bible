import SwiftUI

@main
struct BibleAppApp: App {
    init() {
        _ = BibleLoader.shared
    }

    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .windowStyle(.hiddenTitleBar)
        .defaultSize(width: 900, height: 700)
    }
}
