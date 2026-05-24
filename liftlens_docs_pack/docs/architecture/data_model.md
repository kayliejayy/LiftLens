# Data Model

## SQLite Tables

```sql
create table if not exists workout_sessions (
  id text primary key,
  started_at text not null,
  ended_at text,
  goal text,
  notes text
);

create table if not exists exercises (
  id text primary key,
  name text not null,
  primary_muscle_group text not null,
  secondary_muscle_groups_json text not null default '[]',
  equipment_json text not null default '[]',
  instructions text,
  safety_notes text
);

create table if not exists workout_sets (
  id text primary key,
  session_id text not null references workout_sessions(id),
  exercise_id text not null references exercises(id),
  started_at text not null,
  ended_at text,
  reps integer,
  weight_value real,
  weight_unit text,
  confidence real,
  source text not null,
  notes text
);

create table if not exists rep_events (
  id text primary key,
  set_id text not null references workout_sets(id),
  rep_index integer not null,
  timestamp text not null,
  confidence real,
  phase_metrics_json text not null default '{}',
  cue text
);

create table if not exists equipment_observations (
  id text primary key,
  timestamp text not null,
  equipment_type text not null,
  confidence real,
  source text not null,
  metadata_json text not null default '{}'
);

create table if not exists journal_entries (
  id text primary key,
  session_id text references workout_sessions(id),
  created_at text not null,
  title text not null,
  body text not null
);
```

## Key Principle

SQLite stores structured truth. The dashboard and markdown journal are views of that truth.

## Example Journal Entry

```text
Workout Summary — 2026-05-18
Goal: Legs

1. Bodyweight Squat
   Set 1: 12 reps, confidence 0.82
   Cue: range looked consistent

2. Push-up
   Set 1: 8 reps, confidence 0.74
   Cue: review camera angle for better form feedback
```
