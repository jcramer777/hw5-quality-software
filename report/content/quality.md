---
title: "What is quality software"
weight: 1
---

Quality software does what its users and the team need, keeps doing it when things go wrong, and stays easy to change and run. For a team, quality is not one property. It is several, such as correctness, reliability, security, maintainability and portability, and a weakness in any one of them costs time later. A new teammate should care because every change they make can quietly lower one of these, and the team can only protect them if everyone knows what they are.

## Correctness

Correct means the software does what the requirements say for the inputs it is meant to handle: the right result, not just a result. Assertions only check what someone wrote them to check. A bug in an unchecked path, such as the unauthorized response, passes every test. My 52 tests passed while a bad token without the `Accept` header returned a 500 instead of a 401.

## Reliability

Correctness is about producing the right answer when things go as expected. Reliability is about behaving predictably when they don't, such as bad input, a missing token or a failing dependency, and doing so consistently over time. Reliable code handles bad input predictably, returning a clear error such as 400 for a task with a missing title (test P4) or 401 for a missing token (test P2), instead of crashing or silently accepting it. The 500 for an invalid token was a reliability failure, because the API crashed instead of returning a clean error.

## Security

Authentication answers "who are you?" and authorization answers "what are you allowed to do?". Laravel Sanctum adds token-based authentication, so Stage 2 can tell who is calling. My tests send no token or a bad token when creating, updating and deleting a task (P2, P3, U2, U3, D1, D2) and expect a 401 each time. But authentication is not the same as authorization: in a two-user test, one logged-in user could update and delete a task that another user created (both returned HTTP 200), because `user_id` is saved when a task is created but never checked on update or delete. The Stage 1 contract has no per-owner rule, so this matches the contract and is listed as a known limitation in my HW4 tutorial, but it still shows the difference between authentication and authorization.

## Maintainability

Splitting React into TodoInput, TodoList and TodoItem gives each piece one job, so a change stays in one file. TypeScript types make the compiler catch mismatches that plain JS only shows at runtime, such as the TS2741 error I triggered on purpose.

## Portability

`run.sh` and Docker with `setup.sh` give everyone the same environment and one-command setup, which removes most "it works on my machine" problems.
