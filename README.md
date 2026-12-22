# DP_Hackathons_Gemini

Hackathon entries, plus a reusable template for packaging them.

| Path | What it is |
|---|---|
| `template/` | Starting point for a new entry. Copy it, don't edit it for one event. |
| `entries/<event>-<project>/` | One self-contained folder per entry (created when the first entry starts) |
| `scripts/check-public.sh` | Checks an entry for secrets, private terms and unfilled placeholders |

## Start an entry

```bash
mkdir -p entries && cp -r template entries/<event>-<project>
```

1. Fill in the rules snapshot in `docs/SUBMISSION.md` from the official rules, before writing code.
2. Build in `src/`, with tests in `tests/`.
3. Replace each `{{PLACEHOLDER}}`. To list what's left: `grep -rn '{{' entries/<event>-<project>`
4. Work through `docs/RELEASE_CHECKLIST.md` before submitting.

If the event wants a dedicated repo, copy the entry folder out as the new repo's root.

## This repo is public

Anything pushed here, on any branch, should be treated as published for good.
Keep out credentials, personal or customer data, and private product code, names or plans.
Entries use new code and synthetic or openly licensed data.

`scripts/check-public.sh` reads private terms from `.private-terms` in the repo root, one per
line. That file is gitignored because the list itself is sensitive. Create it once per clone.
