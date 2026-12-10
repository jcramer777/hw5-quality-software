---
marp: true
size: 4:3
paginate: true
title: Building Quality Software
style: |
  section { font-size: 26px; }
  section.small { font-size: 21px; }
  pre { white-space: pre-wrap; word-break: break-all; }
  table { font-size: 0.8em; }
---

# Building Quality Software

## A guide for new team members

Josh Cramer, CSC 640, HW5

---

## Who this is for

- New teammates who want to know what quality means in practice
- Built from my own work: HW3 (JavaScript, TypeScript and React to-do apps) and HW4 (a To-Do API built two ways)
- Every claim points to a result you can open
- Report: jcramer777.github.io/hw5-quality-software

---

<!-- _class: small -->

## Five quality attributes to know

- **Correctness:** assertions only check what someone wrote them to check
- **Reliability:** bad input gets a clear error (400 for a missing title, 401 for a missing token), not a crash
- **Security:** Sanctum tokens say who is calling (authentication); my tests expect a 401 for a missing or bad token on create, update and delete; but ownership is not checked (see Evidence)
- **Maintainability:** React components with one job each; types catch mismatches
- **Portability:** `run.sh` and Docker with `setup.sh` give one-command setup

---

<!-- _class: small -->

## Process: plan vs actual in HW4

| Stage | Milestone | Plan | Actual |
|---|---|---|---|
| 1 | Part 1 submission | 11/2 | 11/8 |
| 1 | Milestone 2 | 11/3 | 10/17 |
| 1 | Milestone 3 | 11/4 | 10/17 |
| 1 | Milestone 4 | 11/5 | 11/8 |
| 1 | Milestone 5 | 11/6 | 11/8 |
| 2 | Milestone 1 | 11/25 | 11/28 (Thanksgiving) |
| 2 | Milestone 2 | 11/30 | 11/28 |
| 2 | Milestone 3 | 12/4 | 11/28 |

Stage 1 plan was written after the work, so only Stage 2 shows planning first.

---

## What planning changed

- A written plan gave me realistic tasks each day and kept me from doing too much at once
- Slack saved the schedule: Milestone 1 slipped over Thanksgiving, but 11/30 and 12/4 were still met
- Cost: writing the plan, then updating actual dates and my Canvas progress page
- A plan can be wrong, so build in a buffer

---

<!-- _class: small -->

## Design: one API, built twice

| Concern | Stage 1: raw PHP, MySQL, NGINX | Stage 2: Laravel + Sanctum |
|---|---|---|
| Routing, errors | Hand-written router | Laravel routes, one exception handler |
| Database | Hand-written SQL | Eloquent models and migrations |
| Authentication | My own token table and hashing | Sanctum |
| Setup | Manual, port 8080 | `run.sh` or Docker, port 8000 |

A framework hides complexity behind a boundary. The business rules, the tests and "what correct means" stayed mine.

---

## Design: tradeoffs

- **Framework cost:** big dependency tree, longer install, hidden defaults that can surprise you
- **React:** `TodoInput`, `TodoList`, `TodoItem`: one job each, so a change stays in one file
- **Setup cost:** plain JS needs no build; TypeScript and React need npm and a build
- Worth it as the app grows or is shared

---

<!-- _class: small -->

## Automation: what it replaced

| Tool | What it replaced |
|---|---|
| `run_tests.sh` | Checking the API by hand |
| `run.sh` | Long manual setup (database, `.env`, migrate, seed, start) |
| `setup.sh` + Docker | Installing PHP and MySQL on every machine |
| GitHub Actions | Publishing the report by hand |

Biggest effect: the test script. The same 52 assertions ran on all three versions.

---

## Evidence: 52 of 52, three times

- Stage 1, Stage 2 with `run.sh`, Stage 2 with Docker: all 52 of 52
- The same black-box script was pointed at each version
- It shows the three agree on the tested cases
- It does **not** show the system is correct

---

<!-- _class: small -->

## Evidence: the 401 bug

- Bad token, no `Accept` header, fix removed: **500 Server error**
- With the fix: **401 "Invalid token"**
- Cause in the log: `Route [login] not defined`. Laravel tried to redirect to a login page my API does not have
- Why all 52 tests passed: the test helper always sends `Accept: application/json`, and with that header the answer is a correct 401
- Fix: one line, `redirectGuestsTo(fn () => null)`
- Lesson: tests should behave like a real client

---

## Evidence: authentication is not authorization

- Two-user test on my own machine: Alice creates a task, Bob sends `PUT` and `DELETE` with his own token
- Both returned **HTTP 200**
- `user_id` is saved on create but never compared on update or delete
- A documented limitation: the Stage 1 contract has no per-owner rule
- All 52 tests pass because none checks ownership
- Lesson: knowing who is calling is not the same as limiting what they can do

---

## Evidence: HW3 compile time vs run time

- Removed `completed: false`: `npm run build` failed with `TS2741` before the app ran
- Renamed an input id: the console showed `Element #todoInput is missing...` at `app.js:8`
- TypeScript cannot see `index.html`, so my `getElement` helper checks at run time
- Earlier errors are cheaper to fix

---

## Limitations

- The suite did not catch the 401 bug; I found it with plain `curl`
- No ownership check in my API, and no test for it
- One machine, no load or performance testing
- Small apps: lessons may not carry to large codebases
- All three runs shared one script, so they share its blind spots

---

## Takeaways for a new teammate

1. Test like a real client. A passing test only covers what someone thought to test (52 tests passed with the 401 bug)
2. Plan first and build in slack. The buffer absorbed the Thanksgiving slip
3. Know what your tools hide. A framework default turned a bad token into a 500
4. Authentication is not authorization. Any logged-in user could edit another user's task
5. Automate setup. `run.sh` starts the API in one command, and Docker gives the same environment anywhere

---

<!-- _class: small -->

## Sources and AI assistance

- Sources: CSC 640 course materials; my HW3 and HW4 work; Hugo, GitHub Pages and Actions, Laravel with Sanctum, TypeScript, React, Marp
- I used Claude (Anthropic) as a tutor and scaffolding tool: outline, site skeleton, tables, first drafts of some sentences, experiment suggestions and fact-checks
- I ran every command and experiment myself, and the results shown are mine
- Details: Sources page of the report and the READMEs of HW3 and HW4
