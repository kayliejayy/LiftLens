import Foundation
import Observation

@Observable
final class LiftLensAppState {
    var onboardingProfile = OnboardingProfile()
    var hasCompletedOnboarding = false
    var selectedExercise = Exercise.bodyweightSquat
    var currentSession: WorkoutSession?
    var completedExerciseIDs: Set<String> = []

    private let storage = LiftLensProfileStore()
    private let recommendationEngine = WorkoutRecommendationEngine()

    init() {
        if let savedProfile = storage.loadProfile() {
            onboardingProfile = savedProfile
            hasCompletedOnboarding = true
        }
    }

    var recommendedPlan: WorkoutPlan {
        recommendationEngine.plan(for: onboardingProfile)
    }

    func completeOnboarding() {
        hasCompletedOnboarding = true
        storage.save(profile: onboardingProfile)
    }

    func saveProfileChanges() {
        hasCompletedOnboarding = true
        storage.save(profile: onboardingProfile)
    }

    func completeMockSet(reps: Int, duration: TimeInterval) {
        let set = WorkoutSet(
            exercise: selectedExercise,
            reps: reps,
            duration: duration,
            completedAt: Date()
        )

        completedExerciseIDs.insert(selectedExercise.id)

        currentSession = WorkoutSession(
            id: UUID(),
            startedAt: Date().addingTimeInterval(-duration),
            completedAt: Date(),
            sets: [set],
            feedbackEnabled: onboardingProfile.feedbackPreference == .premiumFeedback,
            coachStyle: onboardingProfile.coachStyle
        )
    }

    func resetDemo() {
        selectedExercise = nextUnlockedExercise ?? recommendedPlan.exercises.first ?? .bodyweightSquat
        currentSession = nil
        completedExerciseIDs = []
    }

    func status(for exercise: Exercise) -> WorkoutExerciseStatus {
        if completedExerciseIDs.contains(exercise.id) {
            return .completed
        }

        if exercise.id == recommendedPlan.exercises.first?.id {
            return .unlocked
        }

        guard let index = recommendedPlan.exercises.firstIndex(where: { $0.id == exercise.id }) else {
            return .locked
        }

        let previousExercise = recommendedPlan.exercises[index - 1]
        return completedExerciseIDs.contains(previousExercise.id) ? .unlocked : .locked
    }

    var nextUnlockedExercise: Exercise? {
        recommendedPlan.exercises.first { exercise in
            status(for: exercise) == .unlocked
        }
    }

    var workoutProgressText: String {
        "\(completedExerciseIDs.count) of \(recommendedPlan.exercises.count) movements - \(recommendedPlan.estimatedDuration)"
    }
}

private struct LiftLensProfileStore {
    private let profileKey = "liftlens.onboardingProfile"

    func loadProfile() -> OnboardingProfile? {
        guard let data = UserDefaults.standard.data(forKey: profileKey) else {
            return nil
        }

        return try? JSONDecoder().decode(OnboardingProfile.self, from: data)
    }

    func save(profile: OnboardingProfile) {
        guard let data = try? JSONEncoder().encode(profile) else {
            return
        }

        UserDefaults.standard.set(data, forKey: profileKey)
    }
}
