import SwiftUI

struct WorkoutNotesScreen: View {
    let profile: OnboardingProfile
    let plan: WorkoutPlan
    let completedExerciseIDs: Set<String>
    let latestSession: WorkoutSession?

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                SectionHeader(
                    eyebrow: "Notes",
                    title: "Workout notes",
                    subtitle: "A quick snapshot of the current plan, profile context, and latest saved set."
                )

                LiftLensPanel {
                    InfoRow(
                        symbol: "clock",
                        title: plan.estimatedDuration,
                        subtitle: "\(completedExerciseIDs.count) of \(plan.exercises.count) movements complete"
                    )
                    InfoRow(
                        symbol: "dial.medium",
                        title: plan.difficultyLabel,
                        subtitle: "\(plan.targetRepRange). \(plan.restGuidance)."
                    )
                    InfoRow(
                        symbol: "target",
                        title: profile.mainGoals.notesText,
                        subtitle: "Goals from profile"
                    )
                }

                LiftLensPanel {
                    Text("Plan")
                        .font(.headline)
                        .foregroundStyle(LiftLensTheme.ink)

                    ForEach(plan.exercises) { exercise in
                        WorkoutNoteExerciseRow(
                            exercise: exercise,
                            isComplete: completedExerciseIDs.contains(exercise.id)
                        )
                    }
                }

                LiftLensPanel {
                    Text("Profile context")
                        .font(.headline)
                        .foregroundStyle(LiftLensTheme.ink)

                    InfoRow(
                        symbol: "figure.strengthtraining.traditional",
                        title: profile.experience.rawValue,
                        subtitle: "Experience"
                    )
                    InfoRow(
                        symbol: "shippingbox",
                        title: profile.equipment.notesText,
                        subtitle: "Equipment"
                    )
                    InfoRow(
                        symbol: "heart.text.square",
                        title: profile.considerations.notesText,
                        subtitle: "Used for workout fit and coaching tone, not medical advice."
                    )
                }

                LiftLensPanel {
                    Text("Latest set")
                        .font(.headline)
                        .foregroundStyle(LiftLensTheme.ink)

                    if let latestSet = latestSession?.sets.first {
                        InfoRow(
                            symbol: "checkmark.seal.fill",
                            title: latestSet.exercise.name,
                            subtitle: "\(latestSet.reps) reps saved"
                        )
                    } else {
                        Text("No completed set yet.")
                            .font(.body)
                            .foregroundStyle(LiftLensTheme.muted)
                    }
                }
            }
            .padding(24)
        }
        .liftLensScreen()
        .navigationTitle("Workout notes")
        .navigationBarTitleDisplayMode(.inline)
    }
}

private struct WorkoutNoteExerciseRow: View {
    let exercise: Exercise
    let isComplete: Bool

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: isComplete ? "checkmark.circle.fill" : "circle")
                .foregroundStyle(isComplete ? LiftLensTheme.accent : LiftLensTheme.muted)

            VStack(alignment: .leading, spacing: 3) {
                Text(exercise.name)
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(LiftLensTheme.ink)

                Text(exercise.subtitle)
                    .font(.caption)
                    .foregroundStyle(LiftLensTheme.muted)
            }

            Spacer()
        }
        .padding(.vertical, 4)
    }
}

private extension Set where Element: RawRepresentable, Element.RawValue == String {
    var notesText: String {
        if isEmpty {
            return "None selected"
        }

        return map(\.rawValue).sorted().joined(separator: ", ")
    }
}

private extension Set where Element == WorkoutConsideration {
    var notesText: String {
        if contains(.none) {
            return "No limitations noted"
        }

        return map(\.rawValue).sorted().joined(separator: ", ")
    }
}

#Preview {
    NavigationStack {
        WorkoutNotesScreen(
            profile: OnboardingProfile(),
            plan: .beginnerLowerBody,
            completedExerciseIDs: [Exercise.bodyweightSquat.id],
            latestSession: nil
        )
    }
}
