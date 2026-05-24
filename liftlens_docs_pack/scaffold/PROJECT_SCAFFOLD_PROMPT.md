# Project Scaffold Setup Prompt — LiftLens

Use this prompt with a coding agent after cloning/copying `Vel-Labs/project-scaffold`.

```text
You are helping initialize a YOLO26 MLX hackathon project called LiftLens.

Goal:
Create a local-first workout buddy app that uses YOLO26 MLX for on-device perception, counts reps, suggests workouts from visible/selected equipment, and automatically writes a workout diary.

Repo governance:
Use the existing project scaffold structure. Keep contracts as canonical truth. Keep docs current. Record major decisions in DECISIONS.md. Do not create broad production architecture before the hackathon MVP works.

Hackathon scope:
v0: one camera -> YOLO26 MLX -> one rep counter -> SQLite row.
v1: local dashboard -> workout catalog -> 1-2 exercises -> automatic workout diary.
v2: equipment suggestions -> one form cue -> motivation -> optional Apple Watch documentation only.

Implementation boundary:
Place runtime code under apps/liftlens/.
Use Python for YOLO26 MLX runtime.
Use SQLite for local storage.
Use local JSON/SQLite catalogs for exercises/equipment.
Use Streamlit or a small local web dashboard unless instructed otherwise.

Safety boundaries:
Do not claim medical advice, physical therapy, injury prevention, or certified form assessment.
Use language like "possible cue," "review this rep," and "not medical advice."
Do not claim Apple Watch integration unless actually implemented.
Do not upload raw video by default.

First tasks:
1. Create apps/liftlens/ package skeleton.
2. Add SQLite migration from docs/architecture/data_model.md.
3. Add workout catalog seed from templates/workout_catalog_seed.json.
4. Add camera smoke test.
5. Add YOLO26 MLX inference smoke test.
6. Add squat rep state machine.
7. Add dashboard showing live count and journal.
8. Add tests for event schemas and workout state machine.
```
