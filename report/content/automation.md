---
title: "Automation"
weight: 4
---

## What was automated

| Tool | What it replaced |
|---|---|
| `code/tests/run_tests.sh` | Re-checking the API by hand, one endpoint at a time |
| `run.sh` | A long manual setup: checking prerequisites, creating the database and user, installing dependencies, writing `.env`, migrating, seeding and starting the server |
| `setup.sh` with Docker | Installing PHP and MySQL on each machine: it builds and starts the app plus MySQL and waits until it is ready |
| GitHub Actions workflow | Building and publishing this report by hand: a push to `main` builds the Hugo site and deploys it to GitHub Pages |

## Which automation mattered most

The biggest effect came from the test script (`code/tests/run_tests.sh`). It replaced re-checking the API by hand. The same 52 acceptance assertions ran against Stage 1 (raw PHP on NGINX), Stage 2 with `run.sh`, and Stage 2 with Docker, and the tests never changed between stages. That is how I could say all three kept the same contract (52 of 52) without re-reading each implementation. `run.sh` and `setup.sh` saved setup time, but the script is what proved the rebuilt versions still behaved the same.

## What automation cost

- Installing prerequisites (PHP and its extensions, Composer, MySQL, Docker) and typing the sudo password stayed manual.
- There was a large dependency tree and a longer first install.
- Docker added image build time and one more tool to debug.
- Writing and maintaining the setup scripts and tests took time up front.

## When automation hid a problem

Yes, an automation hid a problem: the 401 bug. My test helper always sent `Accept: application/json`. With that header Laravel returns a correct 401, so all 52 tests passed on every run. Without it, a bad token made Laravel try to redirect to a `login` route that doesn't exist, and the API returned 500 instead of 401. I found it by capturing examples with plain `curl`, not through the suite. The lesson is that a green automated result only covers what the automation was written to check, and tests should behave like a real client.
