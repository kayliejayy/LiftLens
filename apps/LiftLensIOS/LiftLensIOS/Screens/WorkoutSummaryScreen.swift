import SwiftUI

struct WorkoutSummaryScreen: View {
    let session: WorkoutSession?
    let nextExercise: Exercise?
    let onShowRoadmap: () -> Void
    let onContinueWorkout: (Exercise) -> Void
    let onRestart: () -> Void

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                SectionHeader(
                    eyebrow: "Saved",
                    title: "Workout logged.",
                    subtitle: "Your demo set is now represented as a local workout summary."
                )

                if let session, let set = session.sets.first {
                    SummaryStats(set: set, session: session)
                    FeedbackBlock(session: session)
                }

                VStack(spacing: 12) {
                    if let nextExercise {
                        PrimaryActionButton(
                            title: "Continue workout",
                            systemImage: "arrow.right",
                            action: { onContinueWorkout(nextExercise) }
                        )
                    } else {
                        PrimaryActionButton(title: "Show roadmap", systemImage: "map", action: onShowRoadmap)
                    }

                    if nextExercise != nil {
                        Button(action: onShowRoadmap) {
                            Label("Show roadmap", systemImage: "map")
                                .font(.headline)
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 15)
                        }
                        .buttonStyle(.plain)
                        .foregroundStyle(LiftLensTheme.accent)
                    }

                    Button(action: onRestart) {
                        Label("Restart demo", systemImage: "arrow.counterclockwise")
                            .font(.headline)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 15)
                    }
                    .buttonStyle(.plain)
                    .foregroundStyle(LiftLensTheme.accent)
                }
            }
            .padding(24)
        }
        .liftLensScreen()
        .navigationTitle("Summary")
        .navigationBarTitleDisplayMode(.inline)
    }
}

private struct SummaryStats: View {
    let set: WorkoutSet
    let session: WorkoutSession

    var body: some View {
        LiftLensPanel {
            InfoRow(
                symbol: "checkmark.seal.fill",
                title: set.exercise.name,
                subtitle: "\(set.reps) reps saved"
            )
            InfoRow(
                symbol: "timer",
                title: formattedDuration,
                subtitle: "Total set duration"
            )
            InfoRow(
                symbol: "calendar",
                title: set.completedAt.formatted(date: .abbreviated, time: .shortened),
                subtitle: "Saved locally in this demo flow"
            )
        }
    }

    private var formattedDuration: String {
        let seconds = Int(session.duration.rounded())
        return "\(seconds) seconds"
    }
}

private struct FeedbackBlock: View {
    let session: WorkoutSession
    @State private var selectedCoachStyle: CoachStyle

    init(session: WorkoutSession) {
        self.session = session
        _selectedCoachStyle = State(initialValue: session.coachStyle)
    }

    var body: some View {
        LiftLensPanel {
            Text("Feedback")
                .font(.headline)
                .foregroundStyle(LiftLensTheme.ink)

            if session.feedbackEnabled {
                Text("Personalized feedback preview")
                    .font(.body.weight(.semibold))
                    .foregroundStyle(LiftLensTheme.ink)

                Text("Switch coach styles to show how the same logged set can sound different after the workout.")
                    .font(.body)
                    .foregroundStyle(LiftLensTheme.muted)
                    .fixedSize(horizontal: false, vertical: true)

                VStack(spacing: 8) {
                    ForEach(CoachStyle.allCases) { style in
                        CoachStylePreviewButton(
                            style: style,
                            isSelected: style == selectedCoachStyle,
                            action: { selectedCoachStyle = style }
                        )
                    }
                }

                VStack(alignment: .leading, spacing: 8) {
                    Text(selectedCoachStyle.rawValue)
                        .font(.subheadline.weight(.bold))
                        .foregroundStyle(LiftLensTheme.ink)

                    Text(previewText(for: selectedCoachStyle))
                        .font(.body)
                        .foregroundStyle(LiftLensTheme.ink)
                        .fixedSize(horizontal: false, vertical: true)
                }
                .padding(14)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(LiftLensTheme.accent.opacity(0.12))
                .clipShape(RoundedRectangle(cornerRadius: 8, style: .continuous))
            } else {
                Text("Feedback was off, so LiftLens saved the set without coaching notes.")
                    .font(.body)
                    .foregroundStyle(LiftLensTheme.muted)
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
    }

    private func previewText(for style: CoachStyle) -> String {
        switch style {
        case .supportiveCoach:
            "Nice work. \(session.totalReps) reps logged, and you kept the session simple enough to repeat. Next time, keep the same steady pace and focus on feeling balanced at the top."
        case .hypeFriend:
            "\(session.totalReps) reps in the book. That counts, and it counts cleanly. You showed up, finished the set, and now the next one is unlocked."
        case .toughLove:
            "\(session.totalReps) reps logged. Good start. Next time, own the tempo from the first rep and keep the movement controlled all the way up."
        case .straightToPoint:
            "\(session.totalReps) reps saved. Repeat this session to build consistency. Keep the full body in frame so LiftLens can track the set."
        case .quietTracker:
            "\(session.totalReps) reps saved. Set complete."
        }
    }
}

private struct CoachStylePreviewButton: View {
    let style: CoachStyle
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 10) {
                Image(systemName: isSelected ? "checkmark.circle.fill" : "circle")
                    .font(.body.weight(.semibold))

                VStack(alignment: .leading, spacing: 2) {
                    Text(style.rawValue)
                        .font(.subheadline.weight(.bold))
                    Text(style.summary)
                        .font(.caption)
                        .foregroundStyle(isSelected ? .white.opacity(0.85) : LiftLensTheme.muted)
                }

                Spacer(minLength: 0)
            }
            .padding(.horizontal, 12)
            .padding(.vertical, 10)
            .frame(maxWidth: .infinity, alignment: .leading)
        }
        .buttonStyle(.plain)
        .foregroundStyle(isSelected ? .white : LiftLensTheme.ink)
        .background(isSelected ? LiftLensTheme.accent : Color.white)
        .clipShape(RoundedRectangle(cornerRadius: 8, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 8, style: .continuous)
                .stroke(isSelected ? LiftLensTheme.accent : LiftLensTheme.line)
        )
    }
}

#Preview {
    NavigationStack {
        WorkoutSummaryScreen(
            session: WorkoutSession(
                id: UUID(),
                startedAt: Date().addingTimeInterval(-36),
                completedAt: Date(),
                sets: [
                    WorkoutSet(
                        exercise: .bodyweightSquat,
                        reps: 6,
                        duration: 36,
                        completedAt: Date()
                    )
                ],
                feedbackEnabled: true,
                coachStyle: .supportiveCoach
            ),
            nextExercise: .wallPushUp,
            onShowRoadmap: {},
            onContinueWorkout: { _ in },
            onRestart: {}
        )
    }
}
