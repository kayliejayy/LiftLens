# Hackathon Roadmap — LiftLens

This roadmap is intentionally narrow. It focuses on v0, v1, and v2 only.

## Bounded Control Loop

```text
camera frame
  → YOLO26 MLX local inference
  → person/equipment state
  → exercise/session state machine
  → rep/set event
  → SQLite workout log
  → workout diary/dashboard
  → optional cue/encouragement
```

The hackathon build should prove this loop works.

---

# v0 — Technical Smoke Test

## Goal

Prove that the camera-to-rep-log loop works on Apple Silicon.

## Build

- One webcam or iPhone Continuity Camera feed.
- YOLO26 MLX inference on frames.
- Person detection/tracking.
- One simple movement detector.
- One rep counter.
- SQLite insert for each completed set.
- Terminal or minimal dashboard output.

## Recommended v0 Exercise

**Bodyweight squat**.

Reason: the person’s bounding box/centroid changes vertically, so a basic threshold/state-machine approach can count reps without needing full pose estimation.

## v0 Success Criteria

- Camera opens reliably.
- YOLO26 MLX runs locally.
- The app recognizes a person.
- The app counts at least 3 squat-like repetitions.
- The app writes a workout event to SQLite.

## v0 Cut List

Do not build:
- Apple Watch.
- Supabase.
- Full form check.
- Custom equipment model.
- Paid features.
- Multi-user accounts.

---

# v1 — Hackathon MVP

## Goal

Ship a useful workout diary that logs a short workout automatically.

## Build

- Live local camera dashboard.
- YOLO26 MLX person detection/tracking.
- Exercise catalog from local JSON/SQLite.
- Muscle group selector.
- Equipment selector or camera-assisted equipment panel.
- Rep counter for 1–2 exercises.
- Workout diary with set records.
- End-of-workout summary.
- One light coaching cue.

## Recommended v1 Flow

```text
User opens LiftLens
  → camera sees workout space
  → app detects person and optionally equipment
  → user selects “Legs” or “Back + Biceps”
  → app suggests a short stack
  → user performs a set
  → app counts reps
  → app writes the set into the workout diary
  → app gives encouragement/cue
```

## Recommended v1 Exercises

1. Bodyweight squat.
2. Push-up or plank.
3. Optional dumbbell curl only if tracking is reliable.

## Recommended v1 UI Panels

- Live camera view.
- Current exercise.
- Rep count.
- Set history.
- Suggested exercises.
- Workout diary.
- Benchmark/model panel.

## v1 Success Criteria

- A judge can run the app locally.
- The README explains hardware and model variant.
- The demo shows YOLO26 MLX being meaningfully used.
- The app records a real workout diary entry.
- The product story is clear in under 60 seconds.

## v1 Judging Alignment

- Meaningful use of YOLO26 MLX: local person/equipment perception and tracking.
- On-device execution: Apple Silicon local runtime.
- Demo quality: live set counting and automatic journal.
- Technical execution: state machine, SQLite, reproducible setup, benchmarks.
- Creativity: workout diary that writes itself.
- Usefulness: less logging friction and better workout consistency.
- Storytelling: “Train. LiftLens logs it.”

---

# v2 — Hackathon Stretch MVP

## Goal

Make the MVP feel like a polished workout companion instead of a rep counter.

## Stretch Features, In Priority Order

## 1. Equipment-to-workout suggestions

Detect or select available equipment:
- dumbbells
- kettlebell
- resistance band
- bench/chair
- yoga mat

Then suggest exercises from the catalog.

## 2. Better form cues for one exercise

Focus on one movement only.

Example: squat cues:
- range of motion looked shallow
- pause at the top
- camera angle too front-facing for depth cue
- movement tempo looked rushed

## 3. Motivational coaching

Generate simple encouragement based on completed reps:

```text
“Nice. 12 reps logged. Your tempo was more consistent than the last set.”
```

## 4. Instruction card or sprite

Show a simple movement guide:
- static diagram
- emoji/sprite movement stages
- local instruction card

Avoid copyrighted workout videos unless licensed or self-created.

## 5. Apple Watch path

Stretch only if time allows:
- show future HealthKit/WorkoutKit plan
- optional manual export/import
- optional Shortcut/App Intent concept

## v2 Success Criteria

- App suggests a workout from available equipment or selected muscle group.
- App produces a clean workout journal.
- App gives at least one useful cue.
- Optional Apple Watch path is documented, even if not implemented.

---

# Six-Day Execution Plan

## Day 1 — Scaffold and v0

- Clone/copy project scaffold.
- Add docs pack.
- Define contracts and examples.
- Install YOLO26 MLX.
- Run image inference.
- Run webcam inference.
- Create SQLite schema.

## Day 2 — Rep Counter

- Build camera loop.
- Build person tracking wrapper.
- Build squat state machine.
- Write set events to SQLite.
- Add simple dashboard.

## Day 3 — Workout Diary

- Add exercise catalog.
- Add muscle group selector.
- Add suggested workout stack.
- Add workout journal UI.
- Add v1 README.

## Day 4 — Polish and second exercise

- Add push-up/plank or dumbbell curl.
- Improve thresholds.
- Add confidence labels.
- Add benchmark panel.
- Record test clips.

## Day 5 — Stretch Features

- Equipment suggestions.
- Form cue for one exercise.
- Motivational message.
- Optional instruction sprite/card.

## Day 6 — Submission

- Clean README.
- Run setup from scratch.
- Record 60-second video.
- Add social post copy.
- Freeze scope.
- Submit.

---

# Kill Gates

## If rep counting is unreliable

Use a prerecorded controlled clip and document camera-angle requirements.

## If equipment detection is unreliable

Use manual equipment selection for v1 and keep object/equipment detection as v2/future.

## If form check is unreliable

Downgrade to “movement cue” or “review this rep,” not correctness scoring.

## If Apple Watch takes too long

Move it fully to future roadmap.

## If custom training takes too long

Use pretrained YOLO26 MLX and focus on person tracking + workout diary.
