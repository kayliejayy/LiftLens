<p align="center">
  <img src="apps/LiftLensIOS/LiftLensIOS/Assets.xcassets/AppIcon.appiconset/LiftLensIcon-1024.png" alt="LiftLens app icon" width="160">
</p>

# LiftLens

LiftLens is an iOS fitness app prototype built to help beginners and returning gym users feel more confident starting a workout.

The core promise is simple:

> Do the workout. LiftLens logs it.

Instead of asking someone to already know what to do, remember every set, or manually write down their workout afterward, LiftLens guides the user through a beginner-friendly flow: set up a profile, choose a coaching style, start a simple workout, move on camera, and let the app track the set.

## Why LiftLens Exists

Going to the gym can feel intimidating when you are new, returning after time away, or unsure whether you are doing things correctly. A lot of fitness apps assume the user already knows the plan, already knows the equipment, and already has the confidence to track everything manually.

LiftLens is being built for the moment before that confidence exists.

It is meant to reduce:

- confusion about what workout to start with
- anxiety about looking inexperienced
- uncertainty around whether a rep counted
- the friction of logging sets after the workout
- the mental load of remembering what happened during a session

The goal is not to replace a trainer or provide medical advice. The goal is to make the first step feel clearer, more approachable, and easier to repeat.

## Current Demo

The current version demonstrates a beginner squat flow:

1. Open LiftLens.
2. Answer onboarding questions.
3. Choose a coaching style.
4. Choose whether to receive feedback.
5. Get a beginner workout recommendation.
6. Set up the phone camera.
7. Complete a bodyweight squat set.
8. Track reps during the set.
9. Save a local workout summary.
10. View optional feedback and future roadmap items.

This version is intentionally focused. It proves the core loop before expanding into more exercises and deeper workout intelligence.

## Demo Links

- X / Twitter: [X LiftLens demo post](https://x.com/kaylie_jayy/status/2058409579793265140?s=20)
- TikTok: [TikTok LiftLens demo post](https://www.tiktok.com/@jordyn.2.0/video/7643485233811115277)
- LinkedIn: [Linked In LiftLens demo post](https://www.linkedin.com/posts/kaylierader_yolomlx-ugcPost-7464341962574225409-Ggt6/)

## How To Run

1. Clone the repository with submodules:

```bash
git clone --recurse-submodules https://github.com/kayliejayy/LiftLens.git
```

2. Open the Xcode project:

```bash
open apps/LiftLensIOS/LiftLensIOS.xcodeproj
```

3. Select the `LiftLensIOS` scheme and run it on an iPhone or iOS Simulator.

For the camera-based workout tracking demo, use a physical iPhone so the app can access a live camera feed.

## Hardware Used

- MacBook Pro with M1 Pro and 16GB memory
- iPhone 16 Pro Max for the live camera demo

## Model Variant

LiftLens uses `YOLO26n MLX` for low-latency on-device person tracking exploration. The Swift integration uses the community implementation [Vel-Labs/yolo26-mlx-swift](https://github.com/Vel-Labs/yolo26-mlx-swift), included as a Git submodule and referenced by the iOS project.

## Product Intent

LiftLens is designed around confidence and clarity.

For a beginner, that means:

- a workout recommendation that feels doable
- simple setup instructions
- visible rep tracking
- a saved workout summary
- feedback only when the user wants it

For a more experienced user, the same foundation can become:

- automatic workout logging
- rep tracking support
- consistency tracking over time
- optional feedback for improving workout quality

## Technical Direction

LiftLens is built iOS-first with SwiftUI.

The prototype uses:

- SwiftUI for the app interface
- AVFoundation for camera access and preview
- Apple Vision for body pose observations
- YOLO26n MLX through the Swift community implementation for on-device primary subject tracking exploration
- local-first workout data for the demo flow

The intended vision architecture is:

> LiftLens uses on-device vision to identify and stay focused on the person working out, then layers body pose and movement analysis on top for rep tracking.

For the demo, the focus is not broad exercise recognition. The focus is proving that a single workout flow can go from camera input to tracked reps to a saved workout record.

## What LiftLens Does Not Claim

LiftLens does not currently claim to:

- provide medical advice
- prevent injuries
- guarantee perfect form
- replace a certified trainer
- diagnose movement issues

Any feedback should be understood as general workout guidance or possible movement cues, not medical or clinical instruction.

## Roadmap

Planned future directions include:

- more exercises such as push-ups, planks, lunges, curls, and gym movements
- guided exercise demos
- a richer workout diary
- saved sessions and progress summaries
- stronger on-device tracking
- Apple Watch, HealthKit, and WorkoutKit exploration
- optional sharing with trainers or coaches

## Project Structure

```text
apps/LiftLensIOS/
  LiftLensIOS.xcodeproj/
  LiftLensIOS/
    App/
    Assets.xcassets/
    Components/
    Models/
    Screens/
    Vision/

docs/
  demo-video/

liftlens_docs_pack/
  contracts/
  docs/
    architecture/
    hackathon/
    product/
    references/
    roadmaps/
  scaffold/
  templates/

vendor/
  yolo26-mlx-swift/        # Git submodule for YOLO26 MLX Swift exploration

LIFTLENS_CODEX_PROMPT.md
feedback_audit.md
```

## Status

LiftLens is currently an early prototype and recorded demo project. It is not yet available on the App Store.

The long-term goal is to launch LiftLens as a downloadable iOS app for people who want workouts to feel less intimidating, more guided, and easier to track.
