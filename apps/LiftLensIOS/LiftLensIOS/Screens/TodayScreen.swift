import SwiftUI

struct TodayScreen: View {
    let profile: OnboardingProfile
    let plan: WorkoutPlan
    let workoutProgressText: String
    let onStartWorkout: () -> Void
    let onViewPlan: () -> Void

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                SectionHeader(
                    eyebrow: greetingEyebrow,
                    title: "Ready when you are.",
                    subtitle: "What would you like to work out today?"
                )

                LiftLensPanel {
                    HStack(alignment: .top, spacing: 14) {
                        Image(systemName: "sparkles")
                            .font(.title3.weight(.semibold))
                            .foregroundStyle(LiftLensTheme.accent)
                            .frame(width: 34, height: 34)

                        VStack(alignment: .leading, spacing: 6) {
                            Text(todayNote)
                                .font(.headline)
                                .foregroundStyle(LiftLensTheme.ink)

                            Text("Your saved profile keeps the workout matched to your goals, experience, equipment, and preferences.")
                                .font(.subheadline)
                                .foregroundStyle(LiftLensTheme.muted)
                                .fixedSize(horizontal: false, vertical: true)
                        }
                    }
                }

                LiftLensPanel {
                    Text(plan.title)
                        .font(.title2.weight(.bold))
                        .foregroundStyle(LiftLensTheme.ink)

                    Text(plan.subtitle)
                        .font(.body)
                        .foregroundStyle(LiftLensTheme.muted)
                        .fixedSize(horizontal: false, vertical: true)

                    InfoRow(
                        symbol: "timer",
                        title: plan.estimatedDuration,
                        subtitle: workoutProgressText
                    )

                    InfoRow(
                        symbol: "dial.medium",
                        title: plan.difficultyLabel,
                        subtitle: "\(plan.targetRepRange) each movement. \(plan.restGuidance)."
                    )
                }

                VStack(spacing: 12) {
                    PrimaryActionButton(
                        title: "Start workout",
                        systemImage: "play.fill",
                        action: onStartWorkout
                    )

                    Button(action: onViewPlan) {
                        Label("View full plan", systemImage: "list.clipboard")
                            .font(.headline)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 15)
                    }
                    .buttonStyle(.plain)
                    .foregroundStyle(LiftLensTheme.accent)
                    .background(LiftLensTheme.surface)
                    .clipShape(RoundedRectangle(cornerRadius: 8, style: .continuous))
                    .overlay(
                        RoundedRectangle(cornerRadius: 8, style: .continuous)
                            .stroke(LiftLensTheme.line)
                    )
                }
            }
            .padding(24)
        }
        .liftLensScreen()
        .navigationTitle("Today")
        .navigationBarTitleDisplayMode(.inline)
    }

    private var greetingEyebrow: String {
        switch profile.experience {
        case .neverWorkedOut, .triedInPast:
            "Start simple"
        case .beginner, .returning:
            "Today's lift"
        case .intermediate:
            "Let's move"
        }
    }

    private var todayNote: String {
        switch profile.coachStyle {
        case .supportiveCoach:
            "A steady session is queued up for you."
        case .hypeFriend:
            "Let’s get a strong one in."
        case .toughLove:
            "Show up, start clean, finish the set."
        case .straightToPoint:
            "Workout ready."
        case .quietTracker:
            "Ready."
        }
    }
}

#Preview {
    NavigationStack {
        TodayScreen(
            profile: OnboardingProfile(),
            plan: .beginnerLowerBody,
            workoutProgressText: "0 of 3 movements - 15-20 min",
            onStartWorkout: {},
            onViewPlan: {}
        )
    }
}
