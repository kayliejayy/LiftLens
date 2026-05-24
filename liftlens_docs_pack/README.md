# LiftLens / Workout Buddy Hackathon Docs Pack

Working name: **LiftLens**. Rename freely.

This pack is designed to be dropped into a clone/copy of `Vel-Labs/project-scaffold` and used as the product truth for a YOLO26 MLX hackathon submission.

## Core MVP Thesis

> LiftLens is an on-device workout buddy that sees the workout space, suggests possible exercises from visible equipment, counts reps, and writes the workout diary automatically.

## Recommended Hackathon Cut

```text
YOLO26 MLX local perception
+ exercise/equipment catalog
+ rep/session state machine
+ SQLite local memory
+ workout journal
+ dashboard
+ stretch: form cues, motivation, Apple Watch/HealthKit path
```

The MVP should not try to be a complete personal trainer. The winning angle is: **workout record keeping disappears**. The user simply works out; the app logs sets, reps, equipment, rough confidence, and notes.

## Suggested Placement in Project Scaffold

```text
docs/product/*          -> product brief, questionnaire, defaults
docs/hackathon/*        -> now roadmap, demo script, checklist
docs/roadmaps/*         -> future roadmap
docs/architecture/*     -> runtime architecture, data model, bounded loop
contracts/*             -> schemas/examples for agent-safe development
templates/*             -> seed catalog and workout journal template
scaffold/*              -> scaffold prompt and AGENTS addendum
```

## Important Safety Boundary

LiftLens should give **fitness coaching cues**, not medical diagnosis, physical therapy advice, or injury clearance. Form checks should be phrased as “possible cue” or “review this rep,” not as absolute correctness.
