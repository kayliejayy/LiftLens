# Default Recommendations

This document exists so the build can move even if every product decision is not finalized.

## Recommended Project Name

**LiftLens**

## Recommended Track

**Useful**

## Recommended User

Beginner-to-intermediate home or home-gym user.

## Recommended MVP Promise

> LiftLens automatically logs your workout while you train.

## Recommended Demo Focus

Automatic workout diary from camera-observed reps.

## Recommended v1 Exercises

1. Bodyweight squat.
2. Push-up or plank.
3. Optional dumbbell curl as stretch.

## Recommended v1 Storage

SQLite local database.

## Recommended v1 UI

Fast local dashboard:
- live camera preview
- current exercise
- rep counter
- set log
- equipment panel
- workout journal

## Recommended v1 Model Use

Use YOLO26 MLX for:
- person detection/tracking
- equipment/object detection where reliable
- segmentation if useful for silhouette/range-of-motion
- local, reproducible inference benchmarks

## Recommended Safety Language

Use:
- “possible form cue”
- “review this rep”
- “range looked shallow”
- “try a side camera angle”

Avoid:
- “your form is medically safe”
- “injury-free”
- “physical therapy-grade”
- “diagnosis”

## Recommended Apple Watch Decision

Keep Apple Watch as stretch/future unless she already has iOS/watchOS experience and can implement it quickly.

## Recommended Monetization Story

Mention as future:
- free tier
- paid personal plan
- trainer/client tier
- optional content/library expansion

Do not build monetization for the hackathon.
