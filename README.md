# better-github-skill, in Blood

A port of [AVGVSTVS96/better-github-skill](https://github.com/AVGVSTVS96/better-github-skill) by Bassim Shahidy
from TypeScript to [Blood](https://github.com/anomalyco/blood). It gives coding agents three commands over the
`gh` CLI, as one native binary that doesn't need Node:

- `better-gh pr-snapshot [pr]`: a PR's checks, files, reviews, comments and thread counts
- `better-gh pr-threads [pr]`: review conversations, with unresolved inline threads
- `better-gh ci-failures [run-id]`: failing jobs, their steps and the log lines around the error

## Install

Needs `gh`, signed in, and Blood 0.0.26 or later to build. Clone this repository into your agent's skills folder and
run `sh build.sh`, which writes `bin/better-gh`.

## Speed

Median times on Linux x86-64 with Node 22.24, against a stand-in `gh` that answers after a fixed delay. Real times depend on GitHub.

| command | own overhead, TypeScript | own overhead, Blood | 300 ms per `gh` call, TypeScript | 300 ms per `gh` call, Blood |
|---|---|---|---|---|
| `pr-snapshot N -R o/r` | 95 ms | 4 ms | 391 ms | 305 ms |
| `pr-snapshot N` | 94 ms | 4 ms | 695 ms | 305 ms |
| `pr-snapshot` | 101 ms | 5 ms | 1003 ms | 606 ms |
| `pr-threads N` | 88 ms | 3 ms | 691 ms | 304 ms |
| `ci-failures RUN` (100,000-line log) | 172 ms | 44 ms | 1079 ms | 940 ms |

On macOS (Apple M5 Max, Node 26.5, gh 2.104) against real GitHub, for one `cli/cli` PR, medians of 5 runs including network time:
`pr-snapshot N` 1939 ms → 1211 ms, with `-R` 1176 ms → 1076 ms; `pr-threads N` 1394 ms → 739 ms, with `-R` 815 ms → 669 ms.

Part of the gain is the language: no Node startup. The larger part, when `-R` is omitted, is that `gh` resolves the
repository inside the real calls, so there is no `gh repo view` to wait for first. The TypeScript version could do that too.

## Differences from the original

- `pr-watch`, added upstream in November 2026, is not ported.
- A `404` inside a job id is no longer mistaken for a missing log.
- Arguments are checked before `gh` runs, and no empty log folder is left behind when nothing failed.
- `--since` takes ISO 8601 only, not every format JavaScript's `Date` accepts.

Blood is pre-alpha. This program makes no network connections of its own; `gh` does all of them.

MIT licensed, like the original. See `LICENSE`.
