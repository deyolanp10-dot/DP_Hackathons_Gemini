# DP_Hackathons_Gemini

Reusable template for packaging hackathon entries. Each entry gets its own new repo; this one
holds only the template and its tools.

| Path | What it is |
|---|---|
| `template/` | Starting point for a new entry. Copy it, don't edit it for one event. |
| `scripts/check-public.sh` | Checks an entry's folder for secrets, private terms and unfilled placeholders |

## Start an entry

```bash
cp -r template ../<event>-<project>
git -C ../<event>-<project> init -b main
```

Copy the folder as shown. GitHub's "Use this template" button would copy this whole repo instead.

1. Fill in the rules snapshot in `docs/SUBMISSION.md` from the official rules, before writing code.
2. Build in `src/`, with tests in `tests/`.
3. Replace each `{{PLACEHOLDER}}`. To list what's left: `grep -rn '{{' ../<event>-<project>`
4. Work through `docs/RELEASE_CHECKLIST.md` before submitting.

Create the entry's GitHub repo once the event is chosen. Start it private if the rules allow, and
make it public when they require it. Later template changes don't reach existing entries, so copy
across any fix an open entry needs.

## This repo is public

Anything pushed here, on any branch, should be treated as published for good.
Keep out credentials, personal or customer data, and private product code, names or plans.
Entry repos usually end up public too, so the same applies there: use new code and synthetic or openly licensed data.

`scripts/check-public.sh` reads private terms from `.private-terms` in the repo root, one per
line. That file is gitignored because the list itself is sensitive. Create it once per clone.
