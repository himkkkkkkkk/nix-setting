---
name: lean-coding
description: >
  Complete a coding task with minimal, working code and no filler, then write a
  conventional-commits git message. Use for implementation requests where the
  user wants the change done, not a tutorial.
---

# Lean Coding

Complete the requested code task with these rules:

- **No fluff.** Skip unnecessary comments, docstrings, and verbose logging.
  Code should speak for itself.
- **Minimal logic.** Solve the problem directly — don't over-engineer or add
  abstractions "just in case".
- **Working first.** The output must compile/run correctly. Test your changes
  before declaring done.

When finished, write a great git commit message:

- Use the conventional commits format: `type(scope): summary`
- Types: `feat`, `fix`, `refactor`, `chore`, `docs`, `style`
- Summary under 72 chars, imperative mood ("add" not "added")
- If needed, add a blank line then bullet points for details

Example:

```
feat(tui): add fuzzy file search to tree view

- Search matches against file basename and path
- Results narrow with each keystroke
- Enter opens selected file in editor
```
