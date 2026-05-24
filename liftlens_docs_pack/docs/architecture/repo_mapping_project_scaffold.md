# Repo Mapping for Vel-Labs Project Scaffold

This project works well with `Vel-Labs/project-scaffold` because LiftLens needs governance, contracts, safety boundaries, roadmaps, and agent-safe scope control.

## Recommended Mapping

```text
README.md
ROADMAP.md
AGENTS.md
DECISIONS.md
CHANGELOG.md

contracts/
  schemas/
  examples/

docs/
  project/
    PROJECT_BRIEF.md
  product/
    QUESTIONNAIRE.md
    DEFAULT_RECOMMENDATIONS.md
  hackathon/
    hackathon_roadmap.md
    demo_script.md
    submission_checklist.md
  roadmaps/
    future_roadmap.md
  architecture/
    ARCHITECTURE.md
    bounded_control_loop.md
    data_model.md
    rep_counting_and_form_strategy.md
    storage_strategy.md
    apple_watch_strategy.md
  references/
    sources.md

apps/
  liftlens/
    # Python/MLX runtime
```

## First Scaffold Task

After copying the scaffold:

1. Rename project to LiftLens or chosen name.
2. Add this docs pack.
3. Update `AGENTS.md` with the addendum.
4. Add schemas/examples into `contracts/`.
5. Add Python runtime under `apps/liftlens/`.
6. Keep `npm run check` as the governance gate.
7. Add Python tests/checks later.

## Decision to Record in DECISIONS.md

> The scaffold TypeScript/contracts layer is the project governance boundary. The YOLO26 MLX runtime is implemented as a Python app under `apps/liftlens/`. Contracts define the allowed workout events, form-feedback language, and safety boundaries before the runtime consumes them.
