import SwiftUI

struct OnboardingScreen: View {
    @Binding var profile: OnboardingProfile
    var completionTitle = "See workout"
    let onComplete: () -> Void

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                SectionHeader(
                    eyebrow: "Setup",
                    title: "Make the first workout feel doable.",
                    subtitle: "A few choices tune the recommendation, workout flow, and coaching tone."
                )

                MultiChoiceSection(
                    title: "Main goals",
                    subtitle: "Select all that apply.",
                    options: MainGoal.allCases,
                    selections: $profile.mainGoals
                )

                SingleChoiceSection(
                    title: "Experience",
                    options: TrainingExperience.allCases,
                    selection: $profile.experience
                )

                MultiChoiceSection(
                    title: "Equipment",
                    subtitle: "Select everything you have access to.",
                    options: EquipmentPreference.allCases,
                    selections: $profile.equipment
                )

                SingleChoiceSection(
                    title: "Workout length",
                    options: WorkoutDuration.allCases,
                    selection: $profile.workoutDuration
                )

                ConsiderationsSection(
                    selections: $profile.considerations,
                    details: $profile.considerationDetails
                )

                CoachStyleSection(selection: $profile.coachStyle)

                FeedbackSection(selection: $profile.feedbackPreference)

                PrimaryActionButton(title: completionTitle, systemImage: "arrow.right", action: onComplete)
            }
            .padding(24)
        }
        .liftLensScreen()
        .navigationTitle("Setup")
        .navigationBarTitleDisplayMode(.inline)
    }
}

private struct SingleChoiceSection<Option: CaseIterable & Equatable & Identifiable & RawRepresentable>: View where Option.RawValue == String, Option.AllCases: RandomAccessCollection {
    let title: String
    let options: Option.AllCases
    @Binding var selection: Option

    var body: some View {
        LiftLensPanel {
            Text(title)
                .font(.headline)
                .foregroundStyle(LiftLensTheme.ink)

            VStack(spacing: 10) {
                ForEach(options) { option in
                    OptionButton(
                        title: option.rawValue,
                        subtitle: nil,
                        isSelected: option == selection,
                        action: { selection = option }
                    )
                }
            }
        }
    }
}

private struct MultiChoiceSection<Option: CaseIterable & Hashable & Identifiable & RawRepresentable>: View where Option.RawValue == String, Option.AllCases: RandomAccessCollection {
    let title: String
    let subtitle: String
    let options: Option.AllCases
    @Binding var selections: Set<Option>

    var body: some View {
        LiftLensPanel {
            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.headline)
                    .foregroundStyle(LiftLensTheme.ink)

                Text(subtitle)
                    .font(.caption)
                    .foregroundStyle(LiftLensTheme.muted)
            }

            VStack(spacing: 10) {
                ForEach(options) { option in
                    OptionButton(
                        title: option.rawValue,
                        subtitle: nil,
                        isSelected: selections.contains(option),
                        action: { toggle(option) }
                    )
                }
            }
        }
    }

    private func toggle(_ option: Option) {
        if selections.contains(option), selections.count > 1 {
            selections.remove(option)
        } else {
            selections.insert(option)
        }
    }
}

private struct ConsiderationsSection: View {
    @Binding var selections: Set<WorkoutConsideration>
    @Binding var details: String

    var body: some View {
        LiftLensPanel {
            VStack(alignment: .leading, spacing: 4) {
                Text("Anything LiftLens should keep in mind?")
                    .font(.headline)
                    .foregroundStyle(LiftLensTheme.ink)

                Text("This helps tailor intensity, substitutions, and coaching tone. LiftLens does not provide medical advice or injury assessment.")
                    .font(.caption)
                    .foregroundStyle(LiftLensTheme.muted)
                    .fixedSize(horizontal: false, vertical: true)
            }

            VStack(spacing: 10) {
                ForEach(WorkoutConsideration.allCases) { consideration in
                    OptionButton(
                        title: consideration.rawValue,
                        subtitle: nil,
                        isSelected: selections.contains(consideration),
                        action: { toggle(consideration) }
                    )
                }
            }

            if selections.contains(.other) || selections.contains(.accessibilityNeed) {
                VStack(alignment: .leading, spacing: 8) {
                    Text("Optional detail")
                        .font(.subheadline.weight(.semibold))
                        .foregroundStyle(LiftLensTheme.ink)

                    TextEditor(text: $details)
                        .frame(minHeight: 88)
                        .padding(8)
                        .scrollContentBackground(.hidden)
                        .background(LiftLensTheme.background)
                        .clipShape(RoundedRectangle(cornerRadius: 8, style: .continuous))
                        .overlay(
                            RoundedRectangle(cornerRadius: 8, style: .continuous)
                                .stroke(LiftLensTheme.line)
                        )
                        .accessibilityLabel("Optional detail")
                }
            }
        }
    }

    private func toggle(_ consideration: WorkoutConsideration) {
        if consideration == .none {
            selections = [.none]
            details = ""
            return
        }

        selections.remove(.none)

        if selections.contains(consideration) {
            selections.remove(consideration)
        } else {
            selections.insert(consideration)
        }

        if selections.isEmpty {
            selections = [.none]
            details = ""
        }
    }
}

private struct CoachStyleSection: View {
    @Binding var selection: CoachStyle

    var body: some View {
        LiftLensPanel {
            Text("Coach style")
                .font(.headline)
                .foregroundStyle(LiftLensTheme.ink)

            VStack(spacing: 10) {
                ForEach(CoachStyle.allCases) { style in
                    OptionButton(
                        title: style.rawValue,
                        subtitle: style.summary,
                        isSelected: style == selection,
                        action: { selection = style }
                    )
                }
            }
        }
    }
}

private struct FeedbackSection: View {
    @Binding var selection: FeedbackPreference

    var body: some View {
        LiftLensPanel {
            VStack(alignment: .leading, spacing: 4) {
                Text("Feedback")
                    .font(.headline)
                    .foregroundStyle(LiftLensTheme.ink)

                Text("For the hackathon demo, feedback previews are available without a payment step.")
                    .font(.caption)
                    .foregroundStyle(LiftLensTheme.muted)
                    .fixedSize(horizontal: false, vertical: true)
            }

            VStack(spacing: 10) {
                ForEach(FeedbackPreference.allCases) { preference in
                    OptionButton(
                        title: preference.rawValue,
                        subtitle: preference.summary,
                        isSelected: preference == selection,
                        action: { selection = preference }
                    )
                }
            }
        }
    }
}

private struct OptionButton: View {
    let title: String
    let subtitle: String?
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 12) {
                Image(systemName: isSelected ? "checkmark.circle.fill" : "circle")
                    .foregroundStyle(isSelected ? LiftLensTheme.accent : LiftLensTheme.muted)

                VStack(alignment: .leading, spacing: 3) {
                    Text(title)
                        .font(.subheadline.weight(.semibold))
                        .foregroundStyle(LiftLensTheme.ink)
                        .lineLimit(2)
                        .minimumScaleFactor(0.85)

                    if let subtitle {
                        Text(subtitle)
                            .font(.caption)
                            .foregroundStyle(LiftLensTheme.muted)
                            .fixedSize(horizontal: false, vertical: true)
                    }
                }

                Spacer(minLength: 0)
            }
            .padding(12)
            .frame(maxWidth: .infinity, minHeight: 48, alignment: .leading)
            .background(isSelected ? LiftLensTheme.accent.opacity(0.10) : LiftLensTheme.background)
            .clipShape(RoundedRectangle(cornerRadius: 8, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: 8, style: .continuous)
                    .stroke(isSelected ? LiftLensTheme.accent.opacity(0.35) : LiftLensTheme.line)
            )
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    NavigationStack {
        OnboardingScreen(profile: .constant(OnboardingProfile()), onComplete: {})
    }
}
