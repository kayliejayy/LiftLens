# Storage Strategy

## Hackathon Recommendation

Use **local SQLite**.

Why:
- fast to implement
- no auth required
- no cloud dependency
- aligns with local/on-device story
- easy to inspect during demo
- simple export to markdown/JSON

## Local Catalog

Use JSON or SQLite for:
- exercise catalog
- equipment catalog
- muscle group mappings
- default workout stacks

## Future Supabase Path

Use Supabase when the app needs:
- accounts
- cloud sync
- shared workout plans
- paid subscriptions
- trainer/client dashboards
- analytics
- remote backups

## Recommended Future Sync Model

```text
local SQLite capture
  → user-approved sync
  → Supabase Postgres
  → trainer/client/sharing views
```

Raw workout video should not upload by default.
