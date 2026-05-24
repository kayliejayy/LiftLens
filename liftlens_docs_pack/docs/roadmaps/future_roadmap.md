# Future Roadmap — LiftLens

This document contains everything beyond the hackathon v0/v1/v2 scope.

---

# 1. Product Roadmap

## v3 — Personal Workout Companion

- Multi-exercise session support.
- Better rep detection per exercise.
- Personal history and trends.
- Rest timer.
- Workout plans by muscle group.
- Saved routines.
- Progression suggestions.
- PR tracking.
- User-defined equipment inventory.

## v4 — Form Coaching

- Exercise-specific form rules.
- Camera-angle guidance.
- Rep-by-rep review.
- “Best rep / review rep” markers.
- Safer cue language.
- Optional pose/keypoint model integration.
- User calibration.

## v5 — Content and Instruction

- Exercise cards.
- Short self-created demo clips.
- Animated sprites.
- Muscle group maps.
- Warm-up and cooldown guidance.
- Mobility/prehab content with safety disclaimers.

---

# 2. Apple Watch / Health Roadmap

## Goals

- Heart-rate context.
- Workout duration.
- Calories/energy summaries where permitted.
- Workout schedule sync.
- Watch-side reminders.
- Rest timer haptics.

## Possible Apple Paths

- HealthKit for health and fitness data storage/access with user permission.
- WorkoutKit for creating/scheduling workouts and syncing scheduled compositions to Apple Watch.
- App Intents/Shortcuts for starting workouts or showing progress.

## Recommended Sequence

1. Document the integration path.
2. Build a native iOS/watchOS proof of concept.
3. Add HealthKit permissions.
4. Add workout session saving.
5. Add watch rest timer or haptic cue.
6. Add WorkoutKit schedule sync if it fits the product.

## Keep Out of Hackathon v1

Do not let Watch integration compete with the YOLO26 MLX demo. It is valuable but not the core judge signal.

---

# 3. SaaS / Supabase Roadmap

## Why Add Supabase Later

A backend becomes useful when the product needs:
- accounts
- multi-device sync
- trainer/client sharing
- paid subscriptions
- analytics
- cloud backup
- content library updates
- social/challenge features

## Suggested Backend Model

- Local SQLite remains the capture-first store.
- Supabase syncs user-approved workout summaries.
- Raw workout video should not upload by default.
- Row-level security should be mandatory for user records.

## Future Tables

- users
- profiles
- workout_sessions
- workout_sets
- exercises
- equipment
- programs
- subscriptions
- trainer_clients
- shared_workouts

---

# 4. Trainer / Coach Roadmap

## Trainer Tier

- Client workout assignment.
- Client progress review.
- Form review clips, if user opted in.
- Shared routines.
- Coach comments.
- Compliance tracking.

## Studio / Small Gym Tier

- Shared equipment catalog.
- Class templates.
- Optional group workout mode.
- Attendance/activity summary.

---

# 5. Monetization Roadmap

## Free Tier

- Local workout diary.
- Basic rep counting.
- Limited exercise suggestions.
- Manual equipment inventory.

## Paid Individual Tier

- Expanded exercise catalog.
- Progress analytics.
- Personalized workout plans.
- More form cues.
- Apple Watch integration.
- Cloud sync/backup.

## Trainer Tier

- Client dashboards.
- Shared programming.
- Review workflows.
- Coach notes.

## Ads Model

Possible but should be handled carefully. Fitness is habit-based and sensitive. Ads can feel disruptive during workouts.

Recommended direction: freemium + subscription before ad-heavy experience.

---

# 6. Privacy, Safety, and Trust Roadmap

## Privacy Principles

- Local-first processing.
- No raw video upload by default.
- Clear permission prompts.
- User-owned workout records.
- Easy deletion/export.

## Safety Principles

- Not medical advice.
- Not physical therapy.
- Not injury clearance.
- Form feedback is suggestive, not definitive.
- Encourage professional guidance for pain, injury, or uncertainty.

## Future Trust Features

- Privacy mode.
- Local-only mode.
- Data export.
- Data deletion.
- Model confidence display.
- “Why did it count this rep?” explanation.

---

# 7. Model Roadmap

## Equipment Detection

Train or fine-tune classes such as:
- dumbbell
- kettlebell
- barbell
- weight plate
- resistance band
- yoga mat
- bench
- medicine ball

## Movement Recognition

Add exercise classifiers or state machines for:
- squat
- push-up
- curl
- shoulder press
- row
- deadlift
- lunge
- plank

## Form Analysis

Potential future approaches:
- YOLO26 segmentation for silhouette/range features.
- Separate pose/keypoint model.
- Rep phase detection.
- Camera-angle calibration.
- Personalized baseline.

---

# 8. Community / Content Roadmap

- User-created routines.
- Public routine library.
- Trainer-created plans.
- Challenge templates.
- Beginner plans.
- Muscle-group filters.
- Equipment-based filters.

---

# 9. Research / Validation Roadmap

- Compare rep counts against manually counted ground truth.
- Test different camera angles.
- Test lighting/background conditions.
- Measure false counts.
- Measure missed reps.
- Evaluate exercise-specific thresholds.
- Validate safety wording with real users.

---

# 10. Long-Term Vision

> LiftLens becomes the local-first workout memory layer: it knows your equipment, what you trained, how consistently you trained, and what you should do next — without making you stop to log every set.
