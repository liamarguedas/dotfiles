---
name: ship
description: Ship the current changes - run checks, review the diff with the code-reviewer agent, commit with a Conventional Commit, push, and open a PR. Only when Liam types /ship.
disable-model-invocation: true
argument-hint: "[optional: what the change is about, or 'no-pr']"
---

# Ship

Liam typed `/ship`, which is his explicit request to commit, push, and open a PR for the current changes.
Follow `~/.claude/steering/GIT.md` throughout; this skill only orders the steps.
Arguments, if any: `$ARGUMENTS` (a hint for the commit/PR summary, or `no-pr` to stop after pushing).

Stop at the first step that fails and report it. Never "fix" a failure by skipping it, weakening a test, or using `--no-verify`.

## 1. Understand what is being shipped

- Run `git status`, `git branch --show-current`, and `git diff` / `git diff --staged`.
- If there is nothing to ship, say so and stop.
- If the working tree mixes unrelated changes, list the groups and ask which to ship. Do not guess.
- Flag any file that may hold secrets (`.env*`, credentials, keys, tokens) and leave it out unless Liam confirms.

## 2. Run the project's checks

Detect the stack and run what exists; skip what is not configured, and say what you skipped.

- **Python (`pyproject.toml`):** `uv sync`, then `uv run ruff check`, `uv run ruff format --check`, `uv run pyright` (if configured), `uv run pytest`.
- **Node (`package.json`):** the `lint`, `typecheck`, and `test` scripts, with the lockfile's package manager.
- **Anything else:** the commands the README, Makefile, or CI config uses.

If a lint or format failure comes from this change, fix it and re-run.
If a test fails, stop and report the failing output in full.

## 3. Review

Run the `code-reviewer` agent on the diff being shipped.

- Verdict **ship**: continue.
- Verdict **ship after fixes**: fix the findings that are clearly correct, re-run step 2, and list what you changed. Ask about any finding you disagree with.
- Verdict **rework**: stop and present the findings.

## 4. Branch, commit, push

- Branch per `GIT.md`. If on `main`/`master` and the repo needs a branch, create `feat/<short-desc>` or `fix/<short-desc>`.
- Stage specific files, never `git add .` / `-A`.
- Commit with a Conventional Commit: imperative subject under ~70 characters, body explaining why.
- Push with `git push -u origin <branch>`.

## 5. Open the PR

Skip if the arguments say `no-pr` or the commit went straight to `main`.

- Use the repo's PR template if one exists (`.github/pull_request_template.md` or `.github/PULL_REQUEST_TEMPLATE/`).
- Otherwise structure the body as: **Summary** (what and why), **Testing** (the exact checks run in step 2 and their result), **Review** (code-reviewer verdict and what was fixed), **Deferred** (anything blocked or left out).
- Open it with `gh pr create`, title under ~70 characters.

## 6. Report

One short block: branch, commit hash, PR link, checks run, and anything skipped or deferred.
