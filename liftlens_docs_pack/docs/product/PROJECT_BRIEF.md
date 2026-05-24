# Project Brief — LiftLens

## One-Liner

LiftLens is an on-device workout buddy that uses YOLO26 MLX to recognize people/equipment, track workout activity, count reps, and automatically maintain a workout diary.

## Why This Exists

Many people fail to track workouts consistently because logging is tedious. They finish a set, forget the number of reps, skip the note, or avoid tracking entirely. LiftLens turns the camera into a quiet workout scribe: it observes the action, updates the session, and gives simple helpful cues.

## Core User Promise

> Do the workout. LiftLens handles the diary.

## Primary User

Default recommendation: a beginner-to-intermediate home or small-gym user who wants accountability and structure without manual logging.

Why: this user benefits from suggestions, rep tracking, motivation, and form reminders, and the demo can be staged at home with simple equipment.

## Challenge Track

Recommended track: **Useful**.

Reason: this solves a real day-to-day problem: workout consistency, decision fatigue, and forgotten logging. It can still be fun and polished, but the strongest judging story is usefulness.

## MVP Scope

The hackathon MVP should focus on:

1. Camera feed.
2. YOLO26 MLX local inference.
3. Person/equipment detection or configured equipment inventory.
4. Exercise suggestion from a small catalog.
5. Rep counting for one or two exercises.
6. SQLite workout log.
7. Workout diary UI.
8. Simple motivational summary.

## Non-Goals for Hackathon MVP

- Full Apple Watch workout app.
- Full SaaS backend.
- Accurate all-exercise form correction.
- Medical/physical-therapy-grade movement assessment.
- Large custom equipment dataset.
- Cloud-hosted personal video processing.

## Product North Star

A trusted, low-friction workout companion that gives people the benefits of a trainer’s memory: what equipment is available, what exercises fit today’s goal, what was performed, and what changed over time.
