---
title: "Evidence from HW3 and HW4"
weight: 5
---

## Where the evidence lives

- HW4 test results, Stage 1: [stage1_results.txt](https://github.com/jcramer777/Josh-Cramer-Repo-CSC640/blob/main/code/tests/results/stage1_results.txt)
- HW4 test results, Stage 2 with run.sh: [stage2_results.txt](https://github.com/jcramer777/Josh-Cramer-Repo-CSC640/blob/main/code/tests/results/stage2_results.txt)
- HW4 test results, Stage 2 with Docker: [stage2-docker_results.txt](https://github.com/jcramer777/Josh-Cramer-Repo-CSC640/blob/main/code/tests/results/stage2-docker_results.txt)
- HW4 test script: [run_tests.sh](https://github.com/jcramer777/Josh-Cramer-Repo-CSC640/blob/main/code/tests/run_tests.sh)
- HW4 Stage 1 vs Stage 2 comparison: [comparison.md](https://github.com/jcramer777/Josh-Cramer-Repo-CSC640/blob/main/presentation/comparison.md)
- HW3 README and screenshots: [evidence/hw3](https://github.com/jcramer777/hw5-quality-software/tree/main/evidence/hw3)

## What the 52 tests showed

(Your words: what do the three 52/52 results show, and what did each run prove?)

## The 401 bug the tests missed

**What I saw.** I sent a POST to `/api/tasks` with a bad token (`Authorization: Bearer badtoken`) and no `Accept` header, after removing the `redirectGuestsTo` line. I expected a 401 but got `500 Internal Server Error` with `{"success":false,"error":"Server error"}`. The Laravel log showed `RouteNotFoundException: Route [login] not defined`. With the line in place, the same request correctly returned 401 "Invalid token". A missing token on `POST /api/tasks` returned 401 either way, so only the invalid-token case was broken.

**Why the tests missed it.** The test helper on line 31 of `run_tests.sh` always sends `Accept: application/json`. With that header, Laravel treats the caller as an API client and returns a correct 401, even without the fix. I confirmed this by removing the fix and repeating the request with the header. So all 52 tests only took the path that worked. The failing path, a request without the header, which is how plain `curl` or a browser might call the API, was never tested.

**The fix.** When authentication fails on a request that doesn't ask for JSON, Laravel tries to redirect the user to a page named "login". This API has no login page, so Laravel crashed trying to build that URL, and the crash became a 500. The `redirectGuestsTo` line tells Laravel not to redirect guests anywhere, so an unauthenticated caller gets a 401 whether or not the header is sent.

**What I would add.** I would send every protected request both with and without the `Accept` header and expect a 401 each time. My suite already has invalid-token tests (P3, U3 and D2), but they only run with the header, so I would run them both ways. I would also check the error message, not just the status code, and I would change the helper on line 31 so the header is optional instead of always added.

## HW3: TypeScript and JavaScript experiments

(Your words: what did you change on purpose, what error did TypeScript give at compile time, and when did plain JavaScript show its error?)

## Limitations

(Your words: two or three things this evidence does not prove.)
