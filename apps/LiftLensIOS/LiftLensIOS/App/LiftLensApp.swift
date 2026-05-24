import SwiftUI

@main
struct LiftLensApp: App {
    @State private var appState = LiftLensAppState()

    var body: some Scene {
        WindowGroup {
            FlowRootView(appState: appState)
        }
    }
}
