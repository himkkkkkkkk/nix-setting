# Web Search

Use this skill when the user asks about current information, news, documentation, or anything that requires looking up facts online.

## Steps

1. **Search with ddgr** — use DuckDuckGo via CLI:
   ```bash
   ddgr --num 5 "your search query"
   ```
   - `--num 5` limits to 5 results (adjust as needed)
   - Add `--json` for machine-parseable output
   - Use `site:docs.python.org` syntax to restrict to a domain

2. **Open a result** if more detail is needed:
   ```bash
   ddgr --url "result-title-prefix"
   ```

3. **Summarize** findings for the user — cite the URLs you found.
