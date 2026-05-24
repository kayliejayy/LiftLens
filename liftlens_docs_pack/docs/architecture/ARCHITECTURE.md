# Architecture — LiftLens

## Recommended Hackathon Architecture

```text
Camera Source
  ├─ Mac webcam
  ├─ USB webcam
  └─ iPhone Continuity Camera

YOLO26 MLX Vision Engine
  ├─ person detection
  ├─ object/equipment detection where reliable
  ├─ tracking
  └─ optional segmentation

Workout State Engine
  ├─ active exercise
  ├─ rep phase
  ├─ rep count
  ├─ confidence
  └─ set complete

Recommendation Engine
  ├─ muscle group selector
  ├─ equipment catalog
  ├─ exercise catalog
  └─ suggested stack

Local Memory
  ├─ SQLite sessions
  ├─ sets
  ├─ reps/events
  └─ journal entries

Dashboard
  ├─ live feed
  ├─ rep count
  ├─ suggested workouts
  ├─ set history
  └─ workout diary
```

## Runtime Boundary

The project scaffold can remain the governance and contract layer. The implementation should live in a separate app boundary:

```text
apps/liftlens/
  liftlens/
    cameras/
    vision/
    workout/
    storage/
    recommendations/
    dashboard/
    alerts/
```

## Critical Design Principle

YOLO26 MLX should provide local perception. The workout engine should convert perception into useful events.

Detection alone is not the product. The product is the transformation:

```text
object/person detections → exercise state → set log → workout diary
```

## Recommended Stack

- Python runtime for YOLO26 MLX and camera handling.
- SQLite for local logs.
- Streamlit or small web dashboard for demo.
- JSON/SQLite exercise catalog.
- Optional Supabase only in future.
- Optional Apple Watch only in future/stretch.
