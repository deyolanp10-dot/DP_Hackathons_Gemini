# Release checklist

Submit at least {{BUFFER_HOURS}} hours before {{DEADLINE}}.

## Safe to publish

- [ ] From the repo root, `scripts/check-public.sh entries/<event>-<project>` passes
- [ ] Commit history checked too (for example with `gitleaks`); the script reads current files only
- [ ] Screenshots, video, PDFs and notebook outputs checked by eye
- [ ] No private product code, names, data or plans
- [ ] Any key that was ever committed or shown on screen has been revoked
- [ ] Demo keys have a spending limit

## Works for a judge

- [ ] README steps followed exactly in a fresh clone, on a clean environment
- [ ] Tests pass
- [ ] Live demo works signed out, or test access is in the form's private field
- [ ] Hosting and API credit will last until judging ends on {{JUDGING_END}}

## Complete

- [ ] Rules page re-read today; the snapshot in `SUBMISSION.md` still matches
- [ ] Licence file added, and it meets the event's rule
- [ ] Third-party code, data and media credited
- [ ] README, video and write-up agree on name, features and numbers
- [ ] All links open in a private window

## Submit

- [ ] Submitted commit tagged: `git tag <event>-submission && git push origin <event>-submission`
- [ ] Form submitted, not left as a draft
- [ ] Confirmation saved outside this repo
- [ ] Submitted version left unchanged until judging ends, unless the rules allow edits
