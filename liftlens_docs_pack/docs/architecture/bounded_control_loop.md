# Bounded Control Loop

The project should stay inside this loop for the hackathon:

```text
1. Observe
   Camera frame enters local runtime.

2. Perceive
   YOLO26 MLX detects person/equipment and/or segmentation masks.

3. Track
   The system maintains identity/state across frames.

4. Interpret
   Exercise state machine decides whether the user is in up/down/hold phase.

5. Record
   The system writes a rep/set/session event to SQLite.

6. Explain
   Dashboard/journal shows what was counted and why.

7. Suggest
   Catalog recommends next exercise based on equipment/muscle group.
```

## Why This Matters

This loop prevents scope creep. It also proves the core product idea: the app converts on-device vision into an automatic workout record.

## Example Event

```json
{
  "event_type": "set_completed",
  "exercise_id": "bodyweight_squat",
  "reps": 12,
  "confidence": 0.82,
  "source": "yolo26mlx_person_tracking",
  "notes": "Rep depth looked consistent for most reps."
}
```

## Allowed Hackathon Actions

- Count reps.
- Log set.
- Suggest workouts.
- Display cues.
- Summarize session.

## Disallowed Hackathon Claims

- Certified personal training assessment.
- Medical advice.
- Injury prevention guarantee.
- Perfect form verification.
- Apple Watch integration unless actually implemented.
