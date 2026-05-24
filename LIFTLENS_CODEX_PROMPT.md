# Codex Prompt - LiftLens iOS Hackathon MVP

You are Codex working inside the LiftLens project.

## Mission

Build **LiftLens V0: Beginner Squat Coach**, a SwiftUI iOS hackathon app for an iPhone 16 Pro Max recorded demo.

The app must demonstrate this complete user flow:

```text
Open app
-> answer onboarding questions
-> choose coaching style
-> enable or disable feedback
-> receive a beginner workout recommendation
-> manually select Bodyweight Squat
-> open camera tracking screen
-> count 5 to 8 squat reps
-> save workout log locally
-> show optional personalized feedback
-> show future roadmap
```

## Product Context

LiftLens is for beginners and returning fitness users who feel unsure, intimidated, or embarrassed when working out. The app should reduce decision fatigue and make workout logging feel automatic.

Core promise:

> Do the workout. LiftLens logs it.

## Build Constraints

1. Build iOS-first using SwiftUI.
2. Use AVFoundation for camera permission and preview.
3. Use local storage only.
4. Do not add Supabase, cloud auth, paid subscriptions, ads, Apple Watch, or HealthKit.
5. Do not store raw workout video.
6. Manual exercise selection is allowed.
7. Only Bodyweight Squat needs to be truly tracked for the hackathon.
8. Other exercises may appear as disabled or coming soon.
9. Keep model integration behind an adapter.
10. Keep the app demoable even if YOLO26 MLX integration is incomplete.

## Technical Architecture

Create or update the iOS app under:

```text
apps/LiftLensIOS/
```

Use this module structure where possible:

```text
LiftLensIOS/
  App/
  Screens/
  Components/
  Camera/
  Vision/
  Workout/
  Feedback/
  Storage/
  Models/
  Resources/
```

Required types:

```text
OnboardingProfile
CoachStyle
FeedbackPreference
Exercise
WorkoutPlan
WorkoutSession
WorkoutSet
WorkoutEvent
PersonObservation
CameraQualitySignal
VisionEngineProtocol
MockVisionEngine
YOLO26MLXVisionEngine
SquatRepCounter
FeedbackGenerator
WorkoutStore
LocalWorkoutStore
```

## Vision Adapter Requirement

Define `VisionEngineProtocol` so the app can use either a real YOLO26 MLX engine or a mock/dev engine.

Suggested protocol shape:

```swift
protocol VisionEngineProtocol {
    func start() async throws
    func stop() async
    var observations: AsyncStream<PersonObservation> { get }
}
```

`PersonObservation` should include enough data for a squat state machine:

```swift
struct PersonObservation: Identifiable, Equatable {
    let id: UUID
    let timestamp: Date
    let boundingBox: CGRect
    let confidence: Double
    let source: VisionObservationSource
}
```

If YOLO26 MLX integration is not ready, use `MockVisionEngine` with simulated observations so the UI, rep counter, and logging flow are still demoable.

## Squat Rep Counter Requirement

Implement `SquatRepCounter` as a deterministic state machine.

State sequence:

```text
standing/top -> descending -> bottom -> ascending -> standing/top = one rep
```

Inputs:

- Person bounding box center Y
- Bounding box height trend
- Timestamp
- Confidence

Outputs:

- Current phase
- Rep count
- Confidence
- Pace estimate
- Movement consistency estimate
- Optional camera setup warning

Add tests for:

1. Smooth 5-rep sequence counts 5 reps.
2. Jitter does not double-count.
3. Low confidence observations are ignored or downgraded.
4. Incomplete squat does not count.
5. Reset works.

## Screens To Implement

### 1. WelcomeScreen

Copy tone:

> LiftLens helps you start with confidence. Pick a workout, move on camera, and let the app log the set.

CTA:

> Start setup

### 2. Onboarding Screens

Questions:

1. Main goal: Lose weight, build muscle, get stronger, general fitness, build confidence
2. Experience: Brand new, beginner, returning after a break, intermediate
3. Equipment: Bodyweight only, dumbbells, resistance bands, gym machines, not sure
4. Coach style: Supportive Coach, Hype Friend, Tough Love, Straight to the Point, Quiet Tracker
5. Feedback: enabled or disabled

### 3. WorkoutRecommendationScreen

Recommend a beginner lower-body workout. Bodyweight Squat is the tracked demo exercise.

Other exercises may be shown as coming soon.

### 4. ExerciseDetailScreen

Show Bodyweight Squat setup instructions:

- Place phone where your full body is visible.
- Stand sideways or at a slight angle if possible.
- Keep lighting clear.
- Start when ready.

### 5. TrackingCameraScreen

Required UI:

- Live camera preview
- Exercise name
- Rep count
- Timer
- Tracking status
- End set button
- Basic camera guidance

### 6. WorkoutSummaryScreen

Show:

- Exercise name
- Reps
- Duration
- Date/time
- Feedback status
- Coach-style feedback if enabled
- Save confirmation

### 7. RoadmapScreen

Show future features:

- Push-ups, planks, lunges, curls
- Exercise demos
- Gym machine guidance
- Optional local progress clips
- Apple Watch and HealthKit
- Trainer sharing
- Advanced feedback

## Feedback Generator

Feedback must change based on coach style.

Examples:

Supportive Coach:

> Nice work. You completed 8 squats and kept a steady rhythm for most of the set. Next time, try slowing down the last few reps so they stay controlled.

Hype Friend:

> Let’s go. 8 reps logged. You showed up and got the set done. Keep that rhythm going next round.

Tough Love:

> Good start. You got 8 reps done, but the last few looked rushed. Slow down next time and make every rep count.

Straight to the Point:

> 8 reps logged. Pace was steady early and faster near the end. Next target: controlled final reps.

Quiet Tracker:

> 8 reps logged. Duration: 34 seconds.

Never say:

- perfect form
- safe form
- injury-proof
- medical-grade
- guaranteed results

## Storage

Use simple local persistence for the hackathon. Acceptable options:

1. SwiftData
2. SQLite
3. Codable JSON file store

Pick the fastest reliable option based on the existing project state. Keep storage behind `WorkoutStore`.

Required saved fields:

- sessionId
- startedAt
- endedAt
- exerciseId
- exerciseName
- reps
- duration
- coachStyle
- feedbackEnabled
- feedbackSummary
- source

## Documentation Updates

When code changes, update:

- `docs/hackathon/hackathon_roadmap.md`
- `docs/hackathon/demo_script.md`
- `docs/architecture/ARCHITECTURE.md`
- `docs/architecture/ios_yolo26_mlx_strategy.md`
- `DECISIONS.md`

## Demo Guardrails

The app may say:

> This prototype tracks a manually selected squat set and logs it locally.

The app must not say:

> It recognizes every exercise, grades perfect form, prevents injury, or fully supports Apple Watch.

## First Implementation Chunk

Start by creating the SwiftUI app skeleton and navigation flow. Then implement local models and onboarding. Only after the clickable flow works should you implement camera preview and rep tracking.

Do not ask broad product questions. Use the docs as source of truth and make practical implementation decisions.
