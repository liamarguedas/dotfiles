# GIT.md

Liam's Git rules. A project's own established conventions override these.

## When to commit and push

- Commit or push only when Liam asks. Typing `/ship` counts as asking for both.
- Repos Liam owns alone with no branch protection (like dotfiles) take direct commits to `main`.
  Every other repo gets a branch (`feat/<desc>`, `fix/<desc>`) and a PR.

## Commits

- Stage specific files, never `git add .` / `-A`.
- Conventional Commits (`feat:`, `fix:`, `docs:`, `refactor:`, `test:`, `chore:`), imperative subject under about 70 characters.
- Prefer new commits over amending.
- Never commit secrets; flag `.env*`, credentials, keys, and tokens before staging.

## Safety

- Confirm before anything destructive: `push --force`, `reset --hard`, `clean -f`, `branch -D`, history rewrites.
- Never use `--no-verify`; fix what the hook complains about.
- Leave `git config` unchanged unless asked.
