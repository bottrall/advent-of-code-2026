# Contributing

[`AGENTS.md`](AGENTS.md) holds the conventions for the code, for people and agents alike. By taking part you agree to follow the [code of conduct](CODE_OF_CONDUCT.md).

## Setup

You need the Ruby in `.ruby-version`. Then, on a fresh checkout:

```sh
bin/setup
```

## Day to day

Everything runs through `bin/`, never a tool directly.

| Script                     | Does                                                                                         |
| -------------------------- | -------------------------------------------------------------------------------------------- |
| `bin/setup`                | installs dependencies on a fresh checkout                                                    |
| `bin/fetch DAY`            | downloads a day's puzzle input to `inputs/`, using `AOC_SESSION` from `.env`                 |
| `bin/run DAY [PART]`       | prints a day's answers, or one part's                                                        |
| `bin/test [paths]`         | runs the tests; pass files to run only those                                                 |
| `bin/lint [--fix] [paths]` | checks lint and formatting; `--fix` fixes what it can                                        |
| `bin/typecheck`            | type-checks the code                                                                         |
| `bin/check`                | `bin/lint --fix`, then `bin/typecheck`, then `bin/test`: run it before calling a change done |
| `bin/ci`                   | runs exactly what CI runs, without fixing anything: run it before you push                   |

## Pull requests

PR titles are [Conventional Commits](https://www.conventionalcommits.org/) (`feat: add X`, `fix: handle Y`), because each becomes the squash commit on `main`; CI checks the title. Fill in the PR template: the problem, the solution, and the proof that it works.
