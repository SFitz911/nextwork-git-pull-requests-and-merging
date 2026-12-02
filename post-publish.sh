#!/usr/bin/env bash
# Professional PR workflow on this repo: issue -> branch -> PR -> merge commit; issue -> branch -> PR -> squash.
set -euo pipefail
gh label create enhancement --repo "$REPO" --force >/dev/null 2>&1 || true
# Secret mission first so both PRs use the template
mkdir -p .github
cat > .github/pull_request_template.md <<'T'
## What does this PR do?

## Why?

Closes #

## How I tested it
- [ ]

## Screenshots / output
T
git add .github && git commit -qm "Add pull request template" && git push -q origin main
I1=$(gh issue create --repo "$REPO" --title "Add a features section to the project page" --body "Plan: add a Features section to index.md listing what the page shows. Done when the section is merged into main." | grep -o '[0-9]*$')
echo "Created issue #$I1"
git switch -q -c feature/features-section
cat >> index.md <<'M'

## Features
- Lists the Git skills I practised
- Links to each practice repo
M
git add index.md && git commit -qm "Add features section" && git push -q -u origin feature/features-section
P1=$(gh pr create --repo "$REPO" --base main --head feature/features-section --title "Add features section" --body "## What does this PR do?
Adds a Features section to index.md.

Closes #$I1

## How I tested it
- [x] Previewed the Markdown" | grep -o '[0-9]*$')
gh pr merge "$P1" --repo "$REPO" --merge --delete-branch=false
git switch -q main && git pull -q origin main
I2=$(gh issue create --repo "$REPO" --title "Add a contact section" --body "Plan: add a Contact section. Several small commits are expected; squash on merge." | grep -o '[0-9]*$')
echo "Created issue #$I2"
git switch -q -c feature/contact-section
printf '\n## Contact\n' >> index.md && git commit -qam "Start contact section"
printf -- '- GitHub: see my profile\n' >> index.md && git commit -qam "Add GitHub link"
printf -- '- Questions: open an issue\n' >> index.md && git commit -qam "Fix wording"
git push -q -u origin feature/contact-section
P2=$(gh pr create --repo "$REPO" --base main --head feature/contact-section --title "Add contact section" --body "## What does this PR do?
Adds a Contact section (3 small commits, squash merge).

Closes #$I2" | grep -o '[0-9]*$')
gh pr merge "$P2" --repo "$REPO" --squash --delete-branch=false
git switch -q main && git pull -q origin main
echo; echo "--- issues ---"; gh issue list --repo "$REPO" --state all
echo; echo "--- pull requests ---"; gh pr list --repo "$REPO" --state all
echo; echo "--- main history ---"; git log --oneline --graph -12
