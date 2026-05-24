# SQLite and Local Storage Notes

## Why SQLite for Hackathon

SQLite is ideal for the MVP because it is:
- local
- portable
- inspectable
- fast enough for workout logs
- easy to export
- compatible with a local-first privacy story

## What SQLite Should Store

- workout sessions
- sets
- rep events
- equipment observations
- form/movement cues
- generated journal entries

## What SQLite Should Not Store by Default

- raw video files
- sensitive biometric data unless necessary
- unbounded frame-level logs

## Export Options

- Markdown workout diary.
- JSON session summary.
- CSV of sets/reps.
