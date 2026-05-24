import SwiftUI

struct RoadmapScreen: View {
    let onRestart: () -> Void

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                SectionHeader(
                    eyebrow: "Next",
                    title: "Where LiftLens goes after the demo.",
                    subtitle: "The first slice proves the beginner squat flow. These are the planned expansions."
                )

                LiftLensPanel {
                    InfoRow(
                        symbol: "figure.strengthtraining.functional",
                        title: "More exercises",
                        subtitle: "Push-ups, planks, lunges, curls, and guided exercise demos."
                    )
                    InfoRow(
                        symbol: "brain.head.profile",
                        title: "YOLO26-MLX-SWIFT",
                        subtitle: "Swap the mock tracker for local iPhone vision observations."
                    )
                    InfoRow(
                        symbol: "chart.line.uptrend.xyaxis",
                        title: "Workout diary",
                        subtitle: "Saved sessions, trends, and progress summaries over time."
                    )
                    InfoRow(
                        symbol: "applewatch",
                        title: "Apple Watch path",
                        subtitle: "Future HealthKit and WorkoutKit integration after the core loop is solid."
                    )
                }

                PrimaryActionButton(title: "Restart demo", systemImage: "arrow.counterclockwise", action: onRestart)
            }
            .padding(24)
        }
        .liftLensScreen()
        .navigationTitle("Roadmap")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack {
        RoadmapScreen(onRestart: {})
    }
}
