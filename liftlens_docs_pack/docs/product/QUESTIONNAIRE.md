# Founder / Builder Questionnaire

Use this before locking the build. Each question includes the recommended default so the project can move quickly.

## 1. Who is the first target user?

Options:
- Beginner at home.
- Intermediate home-gym user.
- Gym user.
- Personal trainer / coach.
- Group class / small studio.

Recommended default: **beginner-to-intermediate home or home-gym user**.

Why: easiest demo environment, strongest everyday value, and fewer privacy/logistics issues than filming in a public gym.

Notes from founder:

```text

```

## 2. What is the primary “wow” moment?

Options:
- It sees equipment and suggests workouts.
- It counts reps automatically.
- It writes the workout journal automatically.
- It gives form cues.
- It motivates the user.

Recommended default: **automatic workout diary + rep count**.

Why: form check is compelling but technically riskier. Automatic logging is valuable, demoable, and achievable.

Notes:

```text

```

## 3. Which exercises should v1 support?

Recommended default:
- Bodyweight squat.
- Push-up or plank.
- Optional dumbbell curl if equipment detection/tracking is reliable.

Why: squats and push-ups can be counted from body position changes; dumbbell curl is attractive but may require custom equipment detection or a controlled setup.

Notes:

```text

```

## 4. Which equipment should the app recognize or use for suggestions?

Recommended v1 catalog:
- Dumbbells.
- Kettlebell.
- Resistance band.
- Bench/chair.
- Yoga mat.
- Barbell.

Recommended hackathon implementation: **local equipment catalog with optional camera detection**.

Why: YOLO26 MLX can be central for person/tracking; custom equipment recognition is a stretch unless time allows fine-tuning or controlled labels.

Notes:

```text

```

## 5. What does “form check” mean for v1?

Recommended default: **gentle form cues for one exercise only**.

Example:
- Squat: “try a deeper range,” “pause at top,” “review side angle.”
- Push-up: “range of motion looked shallow,” “body line may be inconsistent.”

Why: exact form correctness needs pose/keypoint reliability and domain validation. For hackathon, phrase as cues, not guarantees.

Notes:

```text

```

## 6. Should Apple Watch be included?

Recommended default: **not in v1; v2/future only**.

Possible stretch:
- Manual heart-rate/workout summary import.
- Future HealthKit/WorkoutKit integration.
- App Intent/Shortcut to start a workout flow.

Why: watchOS/iOS integration can distract from the YOLO26 MLX challenge. The challenge is about on-device vision.

Notes:

```text

```

## 7. Local-only or SaaS backend?

Recommended default: **local SQLite for hackathon; Supabase future**.

Why: local storage is faster to build and better aligned with privacy. Supabase is useful for accounts, multi-device sync, leaderboards, trainer dashboards, paid plans, and analytics later.

Notes:

```text

```

## 8. What should the demo show in 60 seconds?

Recommended default:
1. Camera sees workout area.
2. App detects person and available equipment.
3. User selects “Back + Biceps” or “Legs.”
4. App suggests exercises.
5. User performs a set.
6. App counts reps.
7. Workout diary updates automatically.
8. App gives one friendly cue.

Notes:

```text

```

## 9. What is the personality of the app?

Options:
- Calm coach.
- Hype buddy.
- Data-driven tracker.
- Funny gym friend.
- Minimalist accountability app.

Recommended default: **encouraging coach with light humor**.

Why: demo-friendly without being cringe or distracting.

Notes:

```text

```

## 10. What is the product name?

Working options:
- LiftLens.
- RepLens.
- SpotterLog.
- FormFriend.
- GymScribe.
- SetMate.
- MotionLog.
- FitScribe.

Recommended default: **LiftLens**.

Why: implies vision + lifting + guidance, and it is easy to explain.

Notes:

```text

```

## 11. What monetization story should be mentioned?

Recommended default: **freemium + paid coach plan, but not built for hackathon**.

Suggested future split:
- Free: workout diary, limited exercise suggestions, basic rep counts.
- Paid: expanded catalog, historical trends, form review, Apple Watch sync, personalized programs.
- Trainer tier: client dashboards and shared programming.

Notes:

```text

```

## 12. What privacy stance should be stated?

Recommended default: **on-device by default; no raw video upload required**.

Why: workout video can be sensitive. Local-first execution makes the product more trustworthy and aligns with the YOLO26 MLX challenge.

Notes:

```text

```
