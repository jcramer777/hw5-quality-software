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

The same test script, `run_tests.sh`, with 52 assertions, was run three times. It only talks to the API over HTTP, so these are black-box tests, and the same script can be pointed at different implementations and environments.

- **Stage 1.** This is the baseline. Passing 52/52 shows the original implementation meets the behaviors the script checks.
- **Stage 2 with `run.sh`.** This runs the Laravel implementation (with Sanctum) on my machine. The same script passing 52/52 shows the new implementation keeps the same visible behavior. It works like a regression test across the change.
- **Stage 2 with Docker.** This is the same Laravel code run in a container built with `setup.sh`. Passing 52/52 shows the app behaves the same in a different environment, so setup no longer depends on my machine. This is the portability result.

**What 52/52 on all three shows.** All three behave the same on the 52 things the script checks. The Stage 2 changes didn't break the existing behavior, and Docker and `run.sh` give equivalent results.

**What it does not show.**

- The API is correct beyond what the 52 assertions check. My 401 bug is the proof: an invalid token without the `Accept` header returned a 500 while every test still passed, because the helper always sent the header.
- All three runs share the same blind spots, since the same script ran each time. A gap in the script is a gap in all three results.
- It says nothing about security gaps the script doesn't check, or about performance.

A matching score means the three agree on the tested cases. It doesn't mean the system is correct.

## The 401 bug the tests missed

**What I saw.** I sent a POST to `/api/tasks` with a bad token (`Authorization: Bearer badtoken`) and no `Accept` header, after removing the `redirectGuestsTo` line. I expected a 401 but got `500 Internal Server Error` with `{"success":false,"error":"Server error"}`. The Laravel log showed `RouteNotFoundException: Route [login] not defined`. With the line in place, the same request correctly returned 401 "Invalid token". A missing token on `POST /api/tasks` returned 401 either way, so only the invalid-token case was broken.

**Why the tests missed it.** The test helper on line 31 of `run_tests.sh` always sends `Accept: application/json`. With that header, Laravel treats the caller as an API client and returns a correct 401, even without the fix. I confirmed this by removing the fix and repeating the request with the header. So all 52 tests only took the path that worked. The failing path, a request without the header, which is how plain `curl` or a browser might call the API, was never tested.

**The fix.** When authentication fails on a request that doesn't ask for JSON, Laravel tries to redirect the user to a page named "login". This API has no login page, so Laravel crashed trying to build that URL, and the crash became a 500. The `redirectGuestsTo` line tells Laravel not to redirect guests anywhere, so an unauthenticated caller gets a 401 whether or not the header is sent.

**What I would add.** I would send every protected request both with and without the `Accept` header and expect a 401 each time. My suite already has invalid-token tests (P3, U3 and D2), but they only run with the header, so I would run them both ways. I would also check the error message, not just the status code, and I would change the helper on line 31 so the header is optional instead of always added.

## HW3: TypeScript and JavaScript experiments

In my first experiment I removed `completed: false` from a todo object, and `npm run build` failed with `TS2741` (a required property is missing) before the app ever ran. In my second experiment I renamed the input's id, and the page still loaded but the console showed `Element #todoInput is missing...` at `app.js:8`. That message is useful because it names the exact element and the line where the problem happened, so I didn't have to hunt through the code to find what broke. TypeScript could not catch this one at compile time because the id lives in `index.html`, which the compiler never sees, so the `getElement` helper I wrote checks it while the page runs.

The two experiments show the difference between a compile-time error and a run-time error: the first stopped the mistake before anyone could run or ship the app, while the second only appeared once the page was running and the code reached that line. Catching a mistake earlier saves time because it's cheaper to fix before it reaches a user, and the error points at the cause right away.

**Limitation.** Both experiments are simple structural mistakes (a missing property and a wrong id), so they don't show whether types or messages like these can catch wrong logic, such as a todo being marked complete when it shouldn't be.

## Authentication is not authorization

While checking the Security section I wrote a two-user test ([ownership_test.sh](https://github.com/jcramer777/hw5-quality-software/blob/main/evidence/hw4/ownership_test.sh), output in [ownership_test_output.txt](https://github.com/jcramer777/hw5-quality-software/blob/main/evidence/hw4/ownership_test_output.txt)), run on my own machine. Alice registers, logs in and creates a task. Bob registers, logs in and sends `PUT` and `DELETE` for Alice's task with his own token. Both returned HTTP 200, and the task was changed and then deleted.

The cause is in `TaskController.php`. `user_id` is saved when a task is created (line 95), but `update()` and `destroy()` only look the task up by id and never compare its owner with the logged-in user. Reading tasks needs no token at all. All 52 tests pass because none of them checks ownership. So the API has authentication (Sanctum identifies the caller) but not authorization (nothing limits what that caller may touch). This is a known limitation, already listed in my [HW4 tutorial](https://jcramer777.github.io/Josh-Cramer-Repo-CSC640/tutorial/): the Stage 1 contract has no per-owner rule, so Stage 2 matches it. The test turns that note into evidence. I first wrote the opposite in a draft of this report and caught it only by reading the code and then testing it.

## Limitations

- **The suite did not catch the 401 bug.** I first found it by capturing the API examples with plain `curl` (see the HW4 comparison), and I later reproduced it by hand. The suite couldn't have caught it, because its helper always sends the `Accept: application/json` header. A passing suite only shows the behaviors someone thought to test.
- **Everything ran on one machine, with no load or performance testing.** All the runs were against `localhost`, so the 52/52 results say nothing about speed, many users at once, or other machines.
- **The apps are small, so the lessons may not carry over.** Experiments on a small todo app are easy to trace, and in a large codebase one missing property or wrong id would be harder to find.
- **All three runs used the same test script.** A gap in the script is a gap in all three results, so 52/52 on each doesn't mean the three are equivalent outside what the script checks.
- **The API has no ownership check.** Any logged-in user can update or delete any task, and none of my 52 tests checks for it. It is documented as a known limitation in the HW4 tutorial, because the Stage 1 contract has no per-owner rule.
