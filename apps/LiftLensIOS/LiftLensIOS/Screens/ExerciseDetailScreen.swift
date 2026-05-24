import SwiftUI

struct ExerciseDetailScreen: View {
    let exercise: Exercise
    let onStartTracking: () -> Void

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                SectionHeader(
                    eyebrow: "Exercise",
                    title: exercise.name,
                    subtitle: "Set up the phone so the tracking screen can see your full movement."
                )

                LiftLensPanel {
                    InfoRow(
                        symbol: "iphone.gen3",
                        title: "Place phone where your full body is visible.",
                        subtitle: "Leave a little space above your head and below your feet."
                    )
                    InfoRow(
                        symbol: "figure.squat",
                        title: cameraAngleTitle,
                        subtitle: cameraAngleSubtitle
                    )
                    InfoRow(
                        symbol: "light.max",
                        title: "Keep lighting clear.",
                        subtitle: "Avoid strong backlight and cluttered backgrounds when you can."
                    )
                }

                LiftLensPanel {
                    Text("Demo target")
                        .font(.headline)
                        .foregroundStyle(LiftLensTheme.ink)

                    Text("Complete 5 to 8 controlled reps, then save the set to unlock the next movement.")
                        .font(.body)
                        .foregroundStyle(LiftLensTheme.muted)
                        .fixedSize(horizontal: false, vertical: true)
                }

                PrimaryActionButton(title: "Start tracking", systemImage: "camera.viewfinder", action: onStartTracking)
            }
            .padding(24)
        }
        .liftLensScreen()
        .navigationTitle(exercise.name)
        .navigationBarTitleDisplayMode(.inline)
    }

    private var cameraAngleTitle: String {
        switch exercise.id {
        case Exercise.bodyweightSquat.id, Exercise.tempoSquat.id, Exercise.supportedChairSquat.id:
            "Turn sideways for squat tracking."
        default:
            "Use the angle shown for this workout."
        }
    }

    private var cameraAngleSubtitle: String {
        switch exercise.id {
        case Exercise.bodyweightSquat.id, Exercise.tempoSquat.id, Exercise.supportedChairSquat.id:
            "Keep the same side-facing angle for the full set so the counter does not mistake repositioning for reps."
        default:
            "Keep your body position consistent during the set."
        }
    }
}

#Preview {
    NavigationStack {
        ExerciseDetailScreen(exercise: .bodyweightSquat, onStartTracking: {})
    }
}
