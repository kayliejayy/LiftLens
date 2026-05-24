import Foundation

struct OnboardingProfile: Codable, Equatable {
    var mainGoals: Set<MainGoal> = [.buildConfidence]
    var experience: TrainingExperience = .neverWorkedOut
    var equipment: Set<EquipmentPreference> = [.bodyweightOnly]
    var workoutDuration: WorkoutDuration = .twenty
    var considerations: Set<WorkoutConsideration> = [.none]
    var considerationDetails = ""
    var coachStyle: CoachStyle = .supportiveCoach
    var feedbackPreference: FeedbackPreference = .logOnly
}

enum MainGoal: String, CaseIterable, Codable, Hashable, Identifiable {
    case loseWeight = "Lose weight"
    case buildMuscle = "Build muscle"
    case getStronger = "Get stronger"
    case generalFitness = "General fitness"
    case buildConfidence = "Build confidence"

    var id: String { rawValue }
}

enum TrainingExperience: String, CaseIterable, Codable, Hashable, Identifiable {
    case neverWorkedOut = "I've never worked out before"
    case triedInPast = "I've worked out a little in the past"
    case beginner = "I work out sometimes"
    case returning = "I'm returning after a break"
    case intermediate = "I work out consistently"

    var id: String { rawValue }
}

enum EquipmentPreference: String, CaseIterable, Codable, Hashable, Identifiable {
    case bodyweightOnly = "Bodyweight only"
    case dumbbells = "Dumbbells"
    case resistanceBands = "Resistance bands"
    case gymMachines = "Gym machines"
    case notSure = "Not sure"

    var id: String { rawValue }
}

enum WorkoutDuration: String, CaseIterable, Codable, Hashable, Identifiable {
    case ten = "10 minutes"
    case twenty = "20 minutes"
    case thirty = "30 minutes"
    case fortyFive = "45 minutes"
    case sixty = "60 minutes"

    var id: String { rawValue }

    var estimatedRange: String {
        switch self {
        case .ten:
            "8-12 min"
        case .twenty:
            "15-20 min"
        case .thirty:
            "25-30 min"
        case .fortyFive:
            "40-45 min"
        case .sixty:
            "50-60 min"
        }
    }

    var movementCount: Int {
        switch self {
        case .ten:
            2
        case .twenty:
            3
        case .thirty:
            4
        case .fortyFive:
            5
        case .sixty:
            6
        }
    }
}

enum WorkoutConsideration: String, CaseIterable, Codable, Hashable, Identifiable {
    case none = "No limitations right now"
    case lowImpact = "Low-impact workouts preferred"
    case kneeComfort = "Knee comfort"
    case backComfort = "Back comfort"
    case shoulderComfort = "Shoulder comfort"
    case balanceMobility = "Balance or mobility support"
    case recovering = "Returning after injury"
    case accessibilityNeed = "Disability or accessibility need"
    case other = "Other"

    var id: String { rawValue }
}

enum CoachStyle: String, CaseIterable, Codable, Hashable, Identifiable {
    case supportiveCoach = "Supportive Coach"
    case hypeFriend = "Hype Friend"
    case toughLove = "Tough Love"
    case straightToPoint = "Straight to the Point"
    case quietTracker = "Quiet Tracker"

    var id: String { rawValue }

    var summary: String {
        switch self {
        case .supportiveCoach:
            "Calm, confidence-building cues."
        case .hypeFriend:
            "High-energy encouragement."
        case .toughLove:
            "Direct motivation with a push."
        case .straightToPoint:
            "Short, practical notes."
        case .quietTracker:
            "Minimal words, clean logging."
        }
    }
}

enum FeedbackPreference: String, CaseIterable, Codable, Hashable, Identifiable {
    case logOnly = "Log workouts only"
    case premiumFeedback = "Get feedback"

    var id: String { rawValue }

    var summary: String {
        switch self {
        case .logOnly:
            "Free workout logging with rep summaries."
        case .premiumFeedback:
            "Preview personalized form notes for the hackathon demo."
        }
    }
}

struct Exercise: Identifiable, Equatable {
    let id: String
    let name: String
    let subtitle: String
    let isTracked: Bool

    func withSubtitle(_ subtitle: String) -> Exercise {
        Exercise(id: id, name: name, subtitle: subtitle, isTracked: isTracked)
    }

    static let bodyweightSquat = Exercise(
        id: "bodyweight-squat",
        name: "Bodyweight Squat",
        subtitle: "Tracked demo exercise",
        isTracked: true
    )

    static let pushUp = Exercise(
        id: "push-up",
        name: "Push-Up",
        subtitle: "Coming soon",
        isTracked: false
    )

    static let plank = Exercise(
        id: "plank",
        name: "Plank",
        subtitle: "Coming soon",
        isTracked: false
    )

    static let supportedChairSquat = Exercise(
        id: "supported-chair-squat",
        name: "Supported Chair Squat",
        subtitle: "Coming soon",
        isTracked: false
    )

    static let wallPushUp = Exercise(
        id: "wall-push-up",
        name: "Wall Push-Up",
        subtitle: "Coming soon",
        isTracked: false
    )

    static let deadBug = Exercise(
        id: "dead-bug",
        name: "Dead Bug",
        subtitle: "Coming soon",
        isTracked: false
    )

    static let bandRow = Exercise(
        id: "band-row",
        name: "Band Row",
        subtitle: "Coming soon",
        isTracked: false
    )

    static let dumbbellCurl = Exercise(
        id: "dumbbell-curl",
        name: "Dumbbell Curl",
        subtitle: "Coming soon",
        isTracked: false
    )

    static let reverseLunge = Exercise(
        id: "reverse-lunge",
        name: "Reverse Lunge",
        subtitle: "Coming soon",
        isTracked: false
    )

    static let tempoSquat = Exercise(
        id: "tempo-squat",
        name: "Tempo Squat",
        subtitle: "Coming soon",
        isTracked: false
    )
}

struct WorkoutPlan: Equatable {
    let title: String
    let subtitle: String
    let difficultyLabel: String
    let targetRepRange: String
    let restGuidance: String
    let estimatedDuration: String
    let exercises: [Exercise]
    let adaptationNotes: [String]

    static let beginnerLowerBody = WorkoutPlan(
        title: "Beginner Lower Body",
        subtitle: "A short session built around confidence, clean movement, and easy logging.",
        difficultyLabel: "Beginner",
        targetRepRange: "5-8 reps",
        restGuidance: "Rest as needed",
        estimatedDuration: "15-20 min",
        exercises: [.bodyweightSquat, .pushUp, .plank],
        adaptationNotes: ["Built for a beginner demo flow."]
    )
}

enum WorkoutExerciseStatus: Equatable {
    case completed
    case unlocked
    case locked
}

struct WorkoutSession: Identifiable, Equatable {
    let id: UUID
    let startedAt: Date
    let completedAt: Date
    let sets: [WorkoutSet]
    let feedbackEnabled: Bool
    let coachStyle: CoachStyle

    var totalReps: Int {
        sets.reduce(0) { $0 + $1.reps }
    }

    var duration: TimeInterval {
        completedAt.timeIntervalSince(startedAt)
    }
}

struct WorkoutSet: Identifiable, Equatable {
    let id = UUID()
    let exercise: Exercise
    let reps: Int
    let duration: TimeInterval
    let completedAt: Date
}
