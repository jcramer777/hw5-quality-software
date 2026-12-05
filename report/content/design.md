---
title: "Design and frameworks"
weight: 3
---

A framework or good structure reduces complexity by hiding details you would otherwise have to handle yourself, so you can think about one level at a time. Laravel hides how a request is routed, how input is validated and how SQL is built, so I write "save this task" and not the plumbing. Good structure does the same thing inside my own code. React components hide how each piece renders behind a small interface (props and state), and a class that exposes `get_full_name()` hides how the name is stored. The complexity doesn't disappear. It moves behind a boundary, so a change usually stays inside one piece. The cost is that hidden behavior can surprise you, as the `redirectGuestsTo` redirect did.

## Frameworks: the same API built twice

The same To-Do API and the same 52 acceptance assertions were built twice: Stage 1 in raw PHP and MySQL behind NGINX, and Stage 2 in Laravel with Sanctum. Source: [comparison.md](https://github.com/jcramer777/Josh-Cramer-Repo-CSC640/blob/main/presentation/comparison.md).

| Concern | Stage 1: raw PHP, MySQL, NGINX | Stage 2: Laravel and Sanctum |
|---|---|---|
| Routing and errors | Hand-written router and repeated error-handling code | Laravel routes and one central exception handler |
| Database | Hand-written SQL and `schema.sql` | Eloquent models and migrations, no raw SQL in the application |
| Authentication | I wrote the token table, hashing and lookup myself | Sanctum issues, hashes and checks bearer tokens |
| Setup | Manual setup, port 8080 | `run.sh` or Docker with `setup.sh`, port 8000 |

**What stayed manual.** The framework did not write the business rules. I still wrote the strict validation messages and the response shapes so Laravel would match the Stage 1 contract exactly, and I still wrote the tests and the documentation and decided what "correct" means. The tests did not change between stages.

**What it cost.** A larger dependency tree, a longer first install, more concepts to learn (middleware, Eloquent casts, the service container), and framework defaults that can surprise you. The 401 bug is the example from this project: Laravel's default for a failed login on a request that does not ask for JSON is to redirect to a `login` route, my API has none, and the result was a 500 instead of a 401.

## Design in HW3: components

Components break an interface into smaller pieces, each with a specific job. In my React app, `TodoInput` handles the form, `TodoList` displays the list, and `TodoItem` displays an individual todo. The `App` component stores the todos and passes callbacks, such as `onDelete`, to its children through props, so a change stays in one file.

The tradeoff is setup. My plain JavaScript app uses just `index.html`, `app.js` and `style.css`, with no installation or build step. The TypeScript and React versions need npm and a build before they run.

For an app this small, the setup was more than the app strictly needed. The plain JavaScript version runs with no install and no build, and I could understand it all at once. I still think the TypeScript version was worth it, because the compiler caught the missing `completed: false` with `TS2741` before the app ran, while the plain JS version would only show a problem at run time. The React split paid off too, because each component had one job.

For a bigger app, the more code, files and people involved, the more the setup is worth it. In a large codebase I can't keep everything in my head, so types that catch mismatches, components with clear boundaries and a repeatable build become necessary. They stop one change from breaking something else, and they let several people work without stepping on each other. For a one-page script or throwaway prototype I would keep plain JS. If the app will grow or be shared, I would pay the setup cost early.
