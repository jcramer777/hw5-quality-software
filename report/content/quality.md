---
title: "What is quality software"
weight: 1
---

(Draft: one short paragraph in your own words: what quality means to a team and why a new teammate should care.)

## Correctness

(Your words: what does correct mean?)

Assertions only check what someone wrote them to check. A bug in an unchecked path, such as the unauthorized response, passes every test.

## Reliability

(Your words: how is this different from correctness?)

Reliable code handles bad input predictably, returning a clear error such as 400 for a task with a missing title (test P4) or 401 for a missing token (test P2), instead of crashing or silently accepting it.

## Security

(Your words: authentication vs authorization.)

Laravel Sanctum adds token-based authentication, so Stage 2 can tell who is calling. A check like `user_id` on a todo is authorization: it stops one logged-in user from reading or changing another user's todos.

## Maintainability

Splitting React into TodoInput, TodoList and TodoItem gives each piece one job, so a change stays in one file. TypeScript types make the compiler catch mismatches that plain JS only shows at runtime, such as the TS2741 error I triggered on purpose.

## Portability

`run.sh` and Docker with `setup.sh` give everyone the same environment and one-command setup, which removes most "it works on my machine" problems.
