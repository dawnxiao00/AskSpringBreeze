import SwiftUI

@main
struct SpringBreezeApp: App {
    var body: some Scene {
        MenuBarExtra("问春风", systemImage: "wind") {
            ContentView()
        }
        .menuBarExtraStyle(.window)
    }
}
