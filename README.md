# Git Pull Requests and Merging

> 📚 **NextWork learning project.** This is a practice project I built while working through NextWork's [Git Pull Requests and Merging](https://nextwork.ai/projects/3ac00a14-cbfc-476a-9a2f-2d9b678880b9) guide. It is part of my **Learning** portfolio and is fully separate from my production projects.

**Category:** Learning › Git & GitHub  
**Status:** ✅ Completed

**Proof:** Official NextWork write-up: [web](https://nextwork.ai/build_a_rag_api_with_fastapi_sfitz9111/docs/3ac00a14-cbfc-476a-9a2f-2d9b678880b9) · [PDF](proof/git-pull-requests-and-merging.pdf)

## Overview

I followed a team-style GitHub workflow on this repository: plan the work in an Issue, build it on a feature branch, open a PR that says `Closes #N`, and merge it. The first PR used a merge commit and the second was squashed. Check the Issues and Pull requests tabs.

## Summary

Two real Issues and two real Pull Requests on this repo, one merged with a merge commit and one squash-merged. Each PR closes its Issue.

The checks behind this are in [`docs/verification.txt`](docs/verification.txt).

## Skills & tools

GitHub Issues, Pull Requests, Merge strategies, gh CLI, PR templates

## What I built

- `index.md`: the page the two features were added to.
- Issue → `feature/features-section` → PR merged with a **merge commit**.
- Issue → `feature/contact-section` (3 commits) → PR **squash-merged** into one commit.
- Secret mission: `.github/pull_request_template.md`.

## How to run

Run `bash post-publish.sh` with `REPO=<owner>/<repo>` and an authenticated `gh` to replay the workflow on your own repo.

## Verification

I ran the verification command on 2026-12-02. The full output is in [`docs/verification.txt`](docs/verification.txt).

```bash
test -f index.md && echo 'index.md present; the PR workflow runs after the repo exists (see docs/post-publish.txt)'
```

## Notes

`docs/post-publish.txt` lists the Issues and PRs that were created and merged.

---

Original project: <https://nextwork.ai/projects/3ac00a14-cbfc-476a-9a2f-2d9b678880b9> · Part of my NextWork Learning portfolio ([hub](https://github.com/SFitz911/nextwork-portfolio)).
