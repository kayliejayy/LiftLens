import SwiftUI

struct WelcomeScreen: View {
    let onStart: () -> Void

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 28) {
                Spacer(minLength: 44)

                VStack(alignment: .leading, spacing: 18) {
                    Text("LiftLens")
                        .font(.system(size: 52, weight: .bold, design: .rounded))
                        .foregroundStyle(LiftLensTheme.ink)

                    Text("LiftLens helps you start with confidence. Pick a workout, move on camera, and let the app log the set.")
                        .font(.title3)
                        .foregroundStyle(LiftLensTheme.muted)
                        .fixedSize(horizontal: false, vertical: true)
                }

                LiftLensPanel {
                    InfoRow(
                        symbol: "camera.viewfinder",
                        title: "Move on camera",
                        subtitle: "The first demo path uses mock tracking, ready for the YOLO26 adapter."
                    )
                    InfoRow(
                        symbol: "list.clipboard",
                        title: "Log the set",
                        subtitle: "A completed squat set becomes a clean workout summary."
                    )
                    InfoRow(
                        symbol: "sparkles",
                        title: "Build confidence",
                        subtitle: "Supportive cues help the workout feel easier to start and repeat."
                    )
                }

                PrimaryActionButton(title: "Start setup", systemImage: "arrow.right", action: onStart)
            }
            .padding(24)
        }
        .liftLensScreen()
        .navigationBarBackButtonHidden()
    }
}

#Preview {
    NavigationStack {
        WelcomeScreen(onStart: {})
    }
}
