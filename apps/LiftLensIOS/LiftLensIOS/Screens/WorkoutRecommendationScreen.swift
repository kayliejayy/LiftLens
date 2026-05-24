import SwiftUI

struct WorkoutRecommendationScreen: View {
    let profile: OnboardingProfile
    let plan: WorkoutPlan
    let statusForExercise: (Exercise) -> WorkoutExerciseStatus
    let workoutProgressText: String
    let onSelectExercise: (Exercise) -> Void

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                SectionHeader(
                    eyebrow: "Recommendation",
                    title: plan.title,
                    subtitle: plan.subtitle
                )

                LiftLensPanel {
                    InfoRow(
                        symbol: "dial.medium",
                        title: plan.difficultyLabel,
                        subtitle: "\(plan.targetRepRange) each movement. \(plan.restGuidance). \(plan.estimatedDuration)."
                    )
                    InfoRow(
                        symbol: "person.fill.checkmark",
                        title: profile.mainGoals.displayText,
                        subtitle: "The plan adjusts based on goals and workout experience."
                    )
                    InfoRow(
                        symbol: "figure.strengthtraining.traditional",
                        title: profile.equipment.displayText,
                        subtitle: "Available equipment changes which movements appear next."
                    )
                    InfoRow(
                        symbol: "heart.text.square",
                        title: profile.considerations.recommendationText,
                        subtitle: "LiftLens uses this for workout fit and coaching tone only, not medical advice."
                    )
                }

                LiftLensPanel {
                    Text("How this plan adapts")
                        .font(.headline)
                        .foregroundStyle(LiftLensTheme.ink)

                    ForEach(plan.adaptationNotes, id: \.self) { note in
                        AdaptationNoteRow(note: note)
                    }
                }

                VStack(alignment: .leading, spacing: 12) {
                    HStack {
                        Text("Workout")
                            .font(.title2.weight(.bold))
                            .foregroundStyle(LiftLensTheme.ink)

                        Spacer()

                        Text(workoutProgressText)
                            .font(.caption.weight(.semibold))
                            .foregroundStyle(LiftLensTheme.muted)
                    }

                    ForEach(plan.exercises) { exercise in
                        let status = statusForExercise(exercise)
                        ExerciseRow(
                            exercise: exercise,
                            status: status,
                            action: { onSelectExercise(exercise) }
                        )
                        .disabled(status == .locked || status == .completed)
                    }
                }
            }
            .padding(24)
        }
        .liftLensScreen()
        .navigationTitle("Workout")
        .navigationBarTitleDisplayMode(.inline)
    }
}

private struct AdaptationNoteRow: View {
    let note: String

    var body: some View {
        HStack(alignment: .top, spacing: 10) {
            Image(systemName: "checkmark.circle")
                .font(.subheadline.weight(.semibold))
                .foregroundStyle(LiftLensTheme.accent)
                .frame(width: 22)

            Text(note)
                .font(.subheadline)
                .foregroundStyle(LiftLensTheme.muted)
                .fixedSize(horizontal: false, vertical: true)
        }
    }
}

private extension Set where Element: RawRepresentable, Element.RawValue == String {
    var displayText: String {
        map(\.rawValue).sorted().joined(separator: ", ")
    }
}

private extension Set where Element == WorkoutConsideration {
    var recommendationText: String {
        if contains(.none) {
            return "No limitations noted"
        }

        return displayText
    }
}

private struct ExerciseRow: View {
    let exercise: Exercise
    let status: WorkoutExerciseStatus
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 14) {
                Image(systemName: status.symbolName)
                    .font(.title3)
                    .foregroundStyle(status.iconColor)
                    .frame(width: 34, height: 34)

                VStack(alignment: .leading, spacing: 4) {
                    Text(exercise.name)
                        .font(.headline)
                        .foregroundStyle(status == .locked ? LiftLensTheme.muted : LiftLensTheme.ink)

                    Text(status.subtitle(for: exercise))
                        .font(.subheadline)
                        .foregroundStyle(LiftLensTheme.muted)
                }

                Spacer()

                if status == .unlocked {
                    Image(systemName: "chevron.right")
                        .font(.subheadline.weight(.semibold))
                        .foregroundStyle(LiftLensTheme.muted)
                }
            }
            .padding(16)
            .background(LiftLensTheme.surface)
            .clipShape(RoundedRectangle(cornerRadius: 8, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: 8, style: .continuous)
                    .stroke(LiftLensTheme.line)
            )
        }
        .buttonStyle(.plain)
    }
}

private extension WorkoutExerciseStatus {
    var symbolName: String {
        switch self {
        case .completed:
            "checkmark.circle.fill"
        case .unlocked:
            "play.circle.fill"
        case .locked:
            "lock"
        }
    }

    var iconColor: Color {
        switch self {
        case .completed, .unlocked:
            LiftLensTheme.accent
        case .locked:
            LiftLensTheme.muted
        }
    }

    func subtitle(for exercise: Exercise) -> String {
        switch self {
        case .completed:
            "Completed"
        case .unlocked:
            exercise.id == Exercise.bodyweightSquat.id ? "Ready to track" : "Unlocked after previous movement"
        case .locked:
            "Finish the previous movement to unlock"
        }
    }
}

#Preview {
    NavigationStack {
        WorkoutRecommendationScreen(
            profile: OnboardingProfile(),
            plan: .beginnerLowerBody,
            statusForExercise: { exercise in
                exercise.id == Exercise.bodyweightSquat.id ? .unlocked : .locked
            },
            workoutProgressText: "0 of 3 movements complete",
            onSelectExercise: { _ in }
        )
    }
}
