import Foundation

struct WorkoutRecommendationEngine {
    func plan(for profile: OnboardingProfile) -> WorkoutPlan {
        let notes = adaptationNotes(for: profile)

        return WorkoutPlan(
            title: title(for: profile),
            subtitle: subtitle(for: profile),
            difficultyLabel: difficultyLabel(for: profile),
            targetRepRange: targetRepRange(for: profile),
            restGuidance: restGuidance(for: profile),
            estimatedDuration: profile.workoutDuration.estimatedRange,
            exercises: exercises(for: profile),
            adaptationNotes: notes
        )
    }

    private func title(for profile: OnboardingProfile) -> String {
        if hasComfortConsideration(profile) {
            return "Comfort-Aware Starter Workout"
        }

        switch profile.experience {
        case .neverWorkedOut:
            return "First-Time Starter Workout"
        case .triedInPast:
            return "Gentle Re-Entry Workout"
        case .beginner:
            return "Beginner Strength Builder"
        case .returning:
            return "Return-to-Routine Workout"
        case .intermediate:
            if profile.mainGoals.contains(.buildMuscle) || profile.mainGoals.contains(.getStronger) {
                return "Focused Strength Session"
            }

            return "Conditioning Strength Session"
        }
    }

    private func legacyTitleFallback(for profile: OnboardingProfile) -> String {
        if profile.mainGoals.contains(.buildMuscle) || profile.mainGoals.contains(.getStronger) {
            return "Beginner Strength Starter"
        }

        if profile.mainGoals.contains(.loseWeight) {
            return "Beginner Movement Starter"
        }

        return "Beginner Lower Body"
    }

    private func subtitle(for profile: OnboardingProfile) -> String {
        if hasComfortConsideration(profile) {
            return "A conservative session that keeps intensity low and leaves room for substitutions."
        }

        switch profile.experience {
        case .neverWorkedOut:
            return "A short first session with simple setup cues, lower reps, and extra room to rest."
        case .triedInPast:
            return "A gentle re-entry session built around steady reps and low friction."
        case .beginner:
            return "A practical beginner session with a clear progression and approachable rep targets."
        case .returning:
            return "A steady session that rebuilds consistency without jumping straight to max effort."
        case .intermediate:
            return "A more challenging session with higher targets and less setup guidance."
        }
    }

    private func difficultyLabel(for profile: OnboardingProfile) -> String {
        if hasComfortConsideration(profile) {
            return "Conservative"
        }

        switch profile.experience {
        case .neverWorkedOut:
            return "First-time"
        case .triedInPast, .returning:
            return "Re-entry"
        case .beginner:
            return "Beginner"
        case .intermediate:
            return "Intermediate"
        }
    }

    private func targetRepRange(for profile: OnboardingProfile) -> String {
        if hasComfortConsideration(profile) || profile.experience == .neverWorkedOut {
            return "4-6 reps"
        }

        switch profile.experience {
        case .triedInPast, .returning:
            return "6-8 reps"
        case .beginner:
            return "8-10 reps"
        case .intermediate:
            return "10-15 reps"
        case .neverWorkedOut:
            return "4-6 reps"
        }
    }

    private func restGuidance(for profile: OnboardingProfile) -> String {
        if hasComfortConsideration(profile) || profile.experience == .neverWorkedOut {
            return "Rest 60-90 seconds or longer"
        }

        switch profile.experience {
        case .triedInPast, .returning:
            return "Rest 60-90 seconds"
        case .beginner:
            return "Rest 45-75 seconds"
        case .intermediate:
            return "Rest 30-60 seconds"
        case .neverWorkedOut:
            return "Rest 60-90 seconds or longer"
        }
    }

    private func exercises(for profile: OnboardingProfile) -> [Exercise] {
        let exercises: [Exercise]

        if hasComfortConsideration(profile) {
            exercises = [
                .supportedChairSquat.withSubtitle("4-6 controlled reps"),
                .wallPushUp.withSubtitle("4-6 controlled reps"),
                .deadBug.withSubtitle("4-6 slow reps per side"),
                .bandRow.withSubtitle("6-8 gentle reps"),
                .plank.withSubtitle("15-25 second hold"),
                .supportedChairSquat.withSubtitle("Optional second round")
            ]
            return capped(exercises, for: profile)
        }

        switch profile.experience {
        case .neverWorkedOut:
            exercises = [
                .supportedChairSquat.withSubtitle("4-6 reps with setup focus"),
                .wallPushUp.withSubtitle("4-6 reps"),
                .deadBug.withSubtitle("4-6 slow reps per side"),
                .supportedChairSquat.withSubtitle("Optional second round")
            ]
        case .triedInPast:
            exercises = [
                .bodyweightSquat.withSubtitle("6-8 steady reps"),
                .wallPushUp.withSubtitle("6-8 steady reps"),
                .deadBug.withSubtitle("6-8 slow reps per side"),
                .plank.withSubtitle("15-25 second hold")
            ]
        case .returning:
            exercises = [
                .bodyweightSquat.withSubtitle("6-8 steady reps"),
                .pushUp.withSubtitle("6-8 reps or modify as needed"),
                .plank.withSubtitle("20-30 second hold"),
                .reverseLunge.withSubtitle("6-8 reps per side")
            ]
        case .beginner:
            exercises = beginnerExercises(for: profile)
        case .intermediate:
            exercises = intermediateExercises(for: profile)
        }

        return capped(exercises, for: profile)
    }

    private func beginnerExercises(for profile: OnboardingProfile) -> [Exercise] {
        if profile.equipment.contains(.resistanceBands) {
            return [
                .bodyweightSquat.withSubtitle("8-10 reps"),
                .bandRow.withSubtitle("8-10 reps"),
                .plank.withSubtitle("25-35 second hold"),
                .pushUp.withSubtitle("6-10 reps"),
                .reverseLunge.withSubtitle("6-8 reps per side"),
                .deadBug.withSubtitle("8-10 reps per side")
            ]
        }

        if profile.equipment.contains(.dumbbells) {
            return [
                .bodyweightSquat.withSubtitle("8-10 reps"),
                .dumbbellCurl.withSubtitle("8-10 reps"),
                .plank.withSubtitle("25-35 second hold"),
                .pushUp.withSubtitle("6-10 reps"),
                .reverseLunge.withSubtitle("6-8 reps per side"),
                .deadBug.withSubtitle("8-10 reps per side")
            ]
        }

        return [
            .bodyweightSquat.withSubtitle("8-10 reps"),
            .pushUp.withSubtitle("6-10 reps"),
            .plank.withSubtitle("25-35 second hold"),
            .supportedChairSquat.withSubtitle("8-10 controlled reps"),
            .reverseLunge.withSubtitle("6-8 reps per side"),
            .deadBug.withSubtitle("8-10 reps per side")
        ]
    }

    private func intermediateExercises(for profile: OnboardingProfile) -> [Exercise] {
        if profile.equipment.contains(.dumbbells) {
            return [
                .tempoSquat.withSubtitle("10-12 reps with 3-second lower"),
                .pushUp.withSubtitle("10-15 reps"),
                .dumbbellCurl.withSubtitle("10-12 reps"),
                .plank.withSubtitle("40-60 second hold"),
                .reverseLunge.withSubtitle("8-10 reps per side"),
                .deadBug.withSubtitle("10-12 reps per side")
            ]
        }

        if profile.equipment.contains(.resistanceBands) {
            return [
                .tempoSquat.withSubtitle("10-12 reps with 3-second lower"),
                .bandRow.withSubtitle("12-15 reps"),
                .reverseLunge.withSubtitle("8-10 reps per side"),
                .plank.withSubtitle("40-60 second hold"),
                .pushUp.withSubtitle("10-15 reps"),
                .deadBug.withSubtitle("10-12 reps per side")
            ]
        }

        return [
            .tempoSquat.withSubtitle("10-12 reps with 3-second lower"),
            .pushUp.withSubtitle("10-15 reps"),
            .reverseLunge.withSubtitle("8-10 reps per side"),
            .plank.withSubtitle("40-60 second hold"),
            .deadBug.withSubtitle("10-12 reps per side"),
            .bodyweightSquat.withSubtitle("Optional finisher")
        ]
    }

    private func adaptationNotes(for profile: OnboardingProfile) -> [String] {
        var notes: [String] = []

        switch profile.experience {
        case .neverWorkedOut:
            notes.append("Use plain setup cues and fewer reps.")
        case .triedInPast:
            notes.append("Use a gentle re-entry pace with simple movement reminders.")
        case .beginner:
            notes.append("Use approachable rep targets and a clear next movement.")
        case .returning:
            notes.append("Prioritize consistency over intensity.")
        case .intermediate:
            notes.append("Increase rep targets and reduce hand-holding.")
        }

        notes.append("Target: \(targetRepRange(for: profile)).")
        notes.append(restGuidance(for: profile) + ".")
        notes.append("Designed for about \(profile.workoutDuration.estimatedRange).")

        if profile.considerations.contains(.lowImpact) {
            notes.append("Prefer low-impact movements.")
        }

        if profile.considerations.contains(.kneeComfort) {
            notes.append("Avoid aggressive depth cues and favor controlled range of motion.")
        }

        if profile.considerations.contains(.backComfort) {
            notes.append("Avoid loaded hinge-heavy suggestions in this starter plan.")
        }

        if profile.considerations.contains(.shoulderComfort) {
            notes.append("Keep upper-body suggestions gentle.")
        }

        if profile.considerations.contains(.balanceMobility) {
            notes.append("Favor stable or supported movements.")
        }

        if profile.considerations.contains(.recovering) {
            notes.append("Use conservative pacing and stop prompts.")
        }

        if profile.considerations.contains(.accessibilityNeed) || profile.considerations.contains(.other) {
            let detail = profile.considerationDetails.trimmingCharacters(in: .whitespacesAndNewlines)
            notes.append(detail.isEmpty ? "Account for the added note when tailoring workout fit." : "User note: \(detail)")
        }

        notes.append("This is personalization for workout fit, not medical advice.")
        return notes
    }

    private func hasComfortConsideration(_ profile: OnboardingProfile) -> Bool {
        profile.considerations.contains { consideration in
            consideration != .none
        }
    }

    private func capped(_ exercises: [Exercise], for profile: OnboardingProfile) -> [Exercise] {
        Array(exercises.prefix(profile.workoutDuration.movementCount))
    }
}
