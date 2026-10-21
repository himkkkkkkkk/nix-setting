---
name: web-search
description: >
  Search the web for current information, documentation, or news when the answer
  is not available locally. Uses the ddgr (DuckDuckGo) CLI, then summarizes
  findings with cited URLs.
---

# Web Search

Use the `ddgr` CLI (DuckDuckGo) to search the web for current information,
documentation, news, or anything you cannot determine from the local codebase.

Search syntax:

```bash
ddgr --num 5 "your query"          # top 5 results
ddgr --num 5 --json "your query"   # machine-parseable (preferred)
ddgr site:docs.python.org "topic"  # restrict to a domain
```

After searching, summarize findings and cite the URLs.
