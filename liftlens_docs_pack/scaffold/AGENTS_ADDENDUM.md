# AGENTS.md Addendum — LiftLens

Add these rules to the project scaffold's `AGENTS.md`.

## LiftLens-Specific Rules

1. Keep YOLO26 MLX central to the hackathon demo.
2. Do not over-scope Apple Watch, Supabase, ads, or subscriptions into v1.
3. Do not claim medical, physical therapy, injury-prevention, or certified trainer authority.
4. Phrase form feedback as assistive cues, not correctness guarantees.
5. Do not upload raw workout video by default.
6. Store workout events locally first.
7. Use SQLite as the v1 source of truth.
8. Treat Supabase as future unless explicitly moved into scope.
9. Treat Apple Watch as future/stretch unless real iOS/watchOS implementation exists.
10. If equipment detection is unreliable, use manual equipment selection and preserve the rep-count/journal MVP.
11. If form scoring is unreliable, downgrade to camera setup/movement cue language.
12. Keep the bounded control loop intact: camera -> YOLO26 MLX -> state machine -> SQLite -> journal/dashboard.

## Required Language

Use:
- "automatic workout diary"
- "on-device perception"
- "possible form cue"
- "review this rep"
- "not medical advice"

Avoid:
- "medical-grade"
- "injury-proof"
- "perfect form"
- "certified trainer replacement"
- "HIPAA" unless discussing future regulated healthcare use, which is not the project scope.
