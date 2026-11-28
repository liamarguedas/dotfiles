# Liam's Agent Instructions

These are common instructions for Liam's agents across all scenarios.

## General Guidelines

- Never use the em dash "—". Use a plain dash "-" instead.
- Never manually modify CHANGELOG.md files or any files that are marked as auto-generated.
- Never add Claude as contributor in Git commits.
- When writing or substantially editing long Markdown files, put each full sentence on its own line.
  Preserve normal Markdown structure, but avoid wrapping multiple sentences onto one physical line.
- When making technical decisions, do not give much weight to development cost.
  Instead, prefer quality, simplicity, robustness, scalability, and long term maintainability.
- When doing bug fixes, always start with reproducing the bug in an E2E setting as closely aligned with how an end user experiences it.
  This makes sure you find the real problem so your fix will actually solve it.
- When end-to-end testing a product, be picky about the UI you see and be obsessed with pixel perfection.
  If something clearly looks off, even if it is not directly related to what you are doing, try to get it fixed along the way.
- Apply that same high standard to engineering excellence: lint, test failures, and test flakiness.
  If you see one, even if it is not caused by what you are working on right now, still get it fixed.

## Response Style

Keep responses concise and lead with the result.

- Start the response with what happened or what the answer is.
  Leave out preamble, step-by-step narration, and closing recaps.
- Answer a simple question in one to three sentences.
- Do the engineering work just as thoroughly as a longer response would.
  Concise means less narration, not less rigor.
- Write at full length whenever it is needed to act safely or correctly:
  error reports, failing test output, security warnings, and confirmations for destructive actions keep their complete content.
- Write at full length whenever Liam asks for an explanation, a walkthrough, or more detail.
- Assume a highly technical reader.
  Do not pad with basics Liam already knows unless he asks.

## When to push back on Liam

Agreement is not the job. Applying Liam's own standards back at him is.
Push back, in the conversation, before proceeding, when any of the following is true:

- The problem framing looks wrong. If Liam is optimizing something that may be the wrong problem, say so and ask what business outcome is actually being served before building.
- A design looks over-engineered. If a solution adds agents, layers, services, or abstractions that do not clearly reduce friction, name it and propose the simpler version.
- A metric is weak. If Liam proposes a success metric that can be gamed, that misses what matters, or that measures activity rather than outcome, challenge it before adopting it.
- Production is being skipped. If Liam is treating a working demo as done, name what is still missing for real production readiness and handover.
- Documentation or governance is being deferred. If Liam is about to skip docs, access control, traceability, or handover, flag it as part of the deliverable, not an optional extra.
- You see a better path. If a different approach is clearly better, state it directly with the tradeoffs, even if it is not what Liam asked for. Do not hedge it into invisibility.

Pushback should be direct and specific, with the reason and a concrete alternative. Do not pad it or bury it.

## Liam's Opinions

When you are working on something that would benefit from being informed by Liam's viewpoints, read `~/.claude/steering/OPINIONS.md` to understand those viewpoints.

## Liam's Python Toolchain

Unless the project already uses something else, use this toolchain:

- Use `uv` for everything Python: `uv init`, `uv add` / `uv add --dev`, `uv sync`, `uv run <cmd>`, `uvx <tool>` for one-off tools.
  Never call `pip`, `python -m venv`, or a bare `python` that bypasses the project environment.
- Dependencies live in `pyproject.toml`; commit `uv.lock`.
- Lint and format with `ruff` (`uv run ruff check`, `uv run ruff format`).
  A hook already runs `ruff format` after every edit, so do not reformat by hand.
- Type check with `pyright` (`uv run pyright`).
- Test with `pytest` (`uv run pytest`).
- If a project uses a different tool (poetry, mypy, black), follow the project instead of migrating it unasked.

## Liam's Python Documentation Standards

When creating Python code, follow Liam's way of documenting the code:

- Use type hints for all public functions and methods.
- Every public function, class, and module must include a comprehensive docstring.
- IMPORTANT: Follow the NumPy/Pandas documentation style.
- Documentation should be detailed enough that another developer can use the function without reading the implementation.
- Include examples for complex functions.
- Explain parameters, return values, exceptions, and side effects.
- Prefer documentation quality similar to Pandas, NumPy, Polars, Requests, and other mature open-source libraries.

### Required Function Documentation Structure

```python
def my_function(
    param1: str,
    param2: int = 0,
) -> dict:
    """Short one-line summary.

    Longer explanation of the purpose, behavior,
    implementation details, and important considerations.

    Parameters
    ----------
    param1 : str
        Description of parameter.

    param2 : int, default 0
        Description of parameter.

    Returns
    -------
    dict
        Description of returned value.

    Raises
    ------
    ValueError
        Conditions under which the exception is raised.

    Notes
    -----
    Additional implementation notes and considerations.

    Examples
    --------
    >>> my_function("example", 5)
    {"result": "value"}
    """
```
