---
name: termurl
description: Run termurl hurl collections headlessly, inspect requests and environments, and chain requests with captures.
---

# termurl

Run `termurl doctor` first; if no config exists, run `termurl init --yes [collection-path]`. The `hurl` binary (version 8 or newer) must be on `PATH`. Never run bare `termurl` in automation because it opens the TUI.

## Discover

- `termurl list --json` lists requests, methods, paths, variables, and variants.
- `termurl show <request>` prints the hurl file; append `@variant` for one variant.
- `termurl env list --json` and `termurl env show <name>` inspect environments. Secrets stay masked unless `--reveal` is passed.
- A request name is the collection-relative path without `.hurl` (for example `specs/get`). Run requests explicitly, never a directory.

## Run

```bash
termurl run specs/get --env dev --json
termurl run auth/login --env dev | jq -r .token
termurl run auth/login users/me --env dev
termurl run anything/post@bad-payload --env dev --json
```

Use `--json` for status, duration, headers, body, asserts, and captures. One request returns an object, multiple requests return an array. Without `--json`, stdout carries only the response body. Multiple requests run in order and share captures. Pass repeatable `--var KEY=value` for ad-hoc variables; captures live only within one run. Use `--quiet` to suppress the stderr report.

stdout carries response bodies or `--json` output; stderr carries reports and diagnostics. Exit codes: `0` all requests passed, `1` usage or configuration error, `2` request could not run, `3` assertion failed.
