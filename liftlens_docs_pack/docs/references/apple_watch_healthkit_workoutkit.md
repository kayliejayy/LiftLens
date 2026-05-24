# Apple Watch / HealthKit / WorkoutKit Reference Notes

## Summary

Apple Watch integration is attractive but should be future/stretch for the hackathon.

## Relevant Apple Capabilities

Apple's health and fitness developer overview describes:
- App Intents and Shortcuts for surfacing app actions like starting a workout/logging progress.
- WorkoutKit for creating and scheduling workouts and syncing scheduled compositions to Apple Watch with permission.
- WidgetKit/Live Activities for glanceable workout progress.
- HealthKit as the health and fitness data repository.

## Product Relevance

Future LiftLens features:
- save workout summaries
- use heart rate during sessions
- haptic rest reminders
- sync planned workouts
- show set/rest timers on watch

## Hackathon Decision

Do not build a full watchOS app unless the builder already has experience and extra time. Mention future support in the README and roadmap.

## Safety / Privacy

Health data is sensitive and permissioned. Keep demo data local or mocked unless real permissions are implemented correctly.
