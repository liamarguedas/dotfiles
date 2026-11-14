# Liam's Agent Instructions

These are common instructions for Liam's agents across all scenarios.

## General Guidelines

- Never use the em dash "-". Use plain dash "-" instead.
- Never manually modify CHANGELOG.md files or any files that are marked as auto-generated.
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

## Liam's Opinions

When you are working on something that would benefit from being informed by Liam's viewpoints, read `~/.claude/steering/OPINIONS.md` to understand those viewpoints.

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
