import SwiftUI

enum AppRoute: Hashable {
    case onboarding
    case recommendation
    case exerciseDetail
    case tracking
    case summary
    case roadmap
    case workoutNotes
    case profile
}

struct FlowRootView: View {
    @Bindable var appState: LiftLensAppState
    @State private var path: [AppRoute] = []

    var body: some View {
        NavigationStack(path: $path) {
            rootScreen
                .navigationDestination(for: AppRoute.self) { route in
                    destination(for: route)
                }
                .toolbar {
                    if appState.hasCompletedOnboarding {
                        ToolbarItem(placement: .topBarTrailing) {
                            AppMenu(
                                onShowWorkoutNotes: showWorkoutNotes,
                                onShowProfile: showProfile
                            )
                        }
                    }
                }
        }
        .tint(LiftLensTheme.accent)
    }

    @ViewBuilder
    private var rootScreen: some View {
        if appState.hasCompletedOnboarding {
            TodayScreen(
                profile: appState.onboardingProfile,
                plan: appState.recommendedPlan,
                workoutProgressText: appState.workoutProgressText,
                onStartWorkout: startTodayWorkout,
                onViewPlan: showRecommendation
            )
        } else {
            WelcomeScreen(onStart: showOnboarding)
        }
    }

    @ViewBuilder
    private func destination(for route: AppRoute) -> some View {
        switch route {
        case .onboarding:
            OnboardingScreen(profile: $appState.onboardingProfile, onComplete: completeOnboarding)
        case .recommendation:
            WorkoutRecommendationScreen(
                profile: appState.onboardingProfile,
                plan: appState.recommendedPlan,
                statusForExercise: appState.status,
                workoutProgressText: appState.workoutProgressText,
                onSelectExercise: showExerciseDetail
            )
        case .exerciseDetail:
            ExerciseDetailScreen(exercise: appState.selectedExercise, onStartTracking: showTracking)
        case .tracking:
            TrackingCameraScreen(exercise: appState.selectedExercise, onFinish: finishMockWorkout)
        case .summary:
            WorkoutSummaryScreen(
                session: appState.currentSession,
                nextExercise: appState.nextUnlockedExercise,
                onShowRoadmap: showRoadmap,
                onContinueWorkout: continueWorkout,
                onRestart: restartDemo
            )
        case .roadmap:
            RoadmapScreen(onRestart: restartDemo)
        case .workoutNotes:
            WorkoutNotesScreen(
                profile: appState.onboardingProfile,
                plan: appState.recommendedPlan,
                completedExerciseIDs: appState.completedExerciseIDs,
                latestSession: appState.currentSession
            )
        case .profile:
            OnboardingScreen(
                profile: $appState.onboardingProfile,
                completionTitle: "Save profile",
                onComplete: saveProfileAndClose
            )
        }
    }

    private func showOnboarding() {
        path.append(.onboarding)
    }

    private func showRecommendation() {
        path.append(.recommendation)
    }

    private func completeOnboarding() {
        appState.completeOnboarding()
        path.removeAll()
    }

    private func saveProfileAndClose() {
        appState.saveProfileChanges()
        closeCurrentRoute()
    }

    private func startTodayWorkout() {
        if let exercise = appState.nextUnlockedExercise ?? appState.recommendedPlan.exercises.first {
            appState.selectedExercise = exercise
            path.append(.exerciseDetail)
        } else {
            path.append(.recommendation)
        }
    }

    private func showExerciseDetail(_ exercise: Exercise) {
        appState.selectedExercise = exercise
        path.append(.exerciseDetail)
    }

    private func showTracking() {
        path.append(.tracking)
    }

    private func finishMockWorkout(reps: Int, duration: TimeInterval) {
        appState.completeMockSet(reps: reps, duration: duration)
        path.append(.summary)
    }

    private func showRoadmap() {
        path.append(.roadmap)
    }

    private func showWorkoutNotes() {
        path.append(.workoutNotes)
    }

    private func showProfile() {
        path.append(.profile)
    }

    private func continueWorkout(_ exercise: Exercise) {
        appState.selectedExercise = exercise
        path.append(.exerciseDetail)
    }

    private func closeCurrentRoute() {
        if !path.isEmpty {
            path.removeLast()
        }
    }

    private func restartDemo() {
        appState.resetDemo()
        path.removeAll()
    }
}

private struct AppMenu: View {
    let onShowWorkoutNotes: () -> Void
    let onShowProfile: () -> Void

    var body: some View {
        Menu {
            Button(action: onShowWorkoutNotes) {
                Label("Workout notes", systemImage: "note.text")
            }

            Button(action: onShowProfile) {
                Label("Profile", systemImage: "person.crop.circle")
            }
        } label: {
            Image(systemName: "ellipsis.circle")
                .font(.title3)
                .accessibilityLabel("More options")
        }
    }
}
