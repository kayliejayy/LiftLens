# Drop-In Plan for Project Scaffold

## Step 1 — Clone Scaffold

```bash
git clone https://github.com/Vel-Labs/project-scaffold liftlens
cd liftlens
```

## Step 2 — Initialize Template

```bash
npm run install:local
npm run init:template -- --project-name="LiftLens" --package-name="liftlens" --yes
npm run check
```

## Step 3 — Drop in Docs

Copy this pack into the repo:

```text
docs/product/*
docs/hackathon/*
docs/roadmaps/*
docs/architecture/*
docs/references/*
contracts/*
templates/*
scaffold/*
```

## Step 4 — Update Root Files

Update:
- README.md
- ROADMAP.md
- AGENTS.md
- DECISIONS.md
- docs/project/PROJECT_BRIEF.md
- docs/architecture/ARCHITECTURE.md
- docs/roadmaps/CURRENT_STATE_AND_NEXT.md

## Step 5 — Add Python Runtime

Create:

```text
apps/liftlens/
  pyproject.toml
  liftlens/
    cameras/
    vision/
    workout/
    storage/
    recommendations/
    dashboard/
  tests/
```

## Step 6 — First Implementation Target

```text
one camera -> YOLO26 MLX -> squat rep counter -> SQLite -> dashboard
```
