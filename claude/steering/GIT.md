wqa
# GIT.md

This file sets Liam's Git and version-control conventions so an agent handles repositories the way Liam expects.
These are defaults. If a project or team has its own established conventions, follow the project.

---

## Core principle

Git is the single source of truth.
This applies to code, agent assets, and automation artifacts, not only application code.

## Branching

- Do not commit directly to `main`/`master`. Work on a branch and open a merge/pull request.
- Protected main branch is the default expectation; assume `main` is protected unless told otherwise.
- Branch naming convention: for example `feature/<short-desc>`, `fix/<short-desc>`.

## Commits

- Only create commits when Liam explicitly asks. If it is unclear, ask first.
- Stage specific files rather than `git add .`, to avoid committing unrelated changes.
- Flag any file that likely contains secrets (`.env`, credentials, tokens) before staging it.
- Prefer new commits over amending. Only amend your own unpushed commits, and only when asked.
- Commit message convention: Conventional Commits (`feat:`, `fix:`, `docs:`, `refactor:`, `test:`, `chore:`), imperative subject under about 70 characters.
- Keep CHANGELOG.md and other auto-generated files untouched .

## Pull / merge requests

- Platform: GitHub.
- Use the platform CLI to open requests (`gh pr create`).
- Keep PR/MR titles concise, under about 70 characters. Put detail in the description.
- Structure the description with a summary of changes, what was tested, and anything still blocked or deferred.

## Safety

- Use non-destructive Git commands by default.
- Destructive operations require explicit confirmation before running: `push --force`, `reset --hard`, `clean -f`, `branch -D`, history rewrites.
- Do not push to a remote unless asked. When pushing a new branch, set upstream with `-u`.
- Preserve hooks. Do not use `--no-verify` unless Liam explicitly asks to skip hooks.
- Leave `git config` unchanged unless asked.

## Secrets and hygiene

- Never commit secrets. Confirm `.gitignore` covers `.env`, credential files, and local artifacts before the first commit.
- Pin dependencies and commit the lock file , so builds are reproducible from the repository.


