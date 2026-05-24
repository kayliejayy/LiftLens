# Supabase Reference Notes

## Why Supabase Is Useful Later

Supabase can support:
- authentication
- cloud Postgres
- trainer/client sharing
- multi-device sync
- subscriptions
- analytics
- workout plan library

## Current Recommendation

Do not use Supabase for v1 unless backend experience is already strong and the app requires account features.

## Local Development

Supabase CLI can run a local Supabase stack for development. This is useful if the future product wants a cloud backend while keeping migrations and schema in version control.

## Row Level Security

Supabase Row Level Security is important for user data because workout records can be private. RLS should be enabled for any cloud user/workout tables in the future.

## Future Sync Pattern

```text
local SQLite session capture
  → user-approved sync event
  → Supabase Postgres
  → trainer/client dashboards
```

## Do Not

- upload raw workout video by default
- skip RLS on user workout records
- make SaaS dependencies critical to the hackathon demo
