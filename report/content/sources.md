---
title: "Sources and AI assistance"
weight: 6
---

## Sources

- **CSC 640 course materials** from Prof. Samuel Cho: the HW3, HW4 and HW5 assignment files and rubrics, and the course examples.
- **My HW3 work:** the JavaScript, TypeScript and React to-do apps, with my README and screenshots, copied to [evidence/hw3](https://github.com/jcramer777/hw5-quality-software/tree/main/evidence/hw3).
- **My HW4 work:** the Stage 1 and Stage 2 To-Do API, the 52-assertion test script and its three results files, the plan files and [comparison.md](https://github.com/jcramer777/Josh-Cramer-Repo-CSC640/blob/main/presentation/comparison.md), all in the [HW4 repository](https://github.com/jcramer777/Josh-Cramer-Repo-CSC640).
- **Tools and frameworks used:** Hugo, GitHub Pages and GitHub Actions, Laravel with Sanctum, PHP and MySQL, TypeScript, React with Vite, and Marp.

## AI assistance

I used Claude (made by Anthropic) as a tutor and scaffolding tool for this report. Claude proposed the page outline and wrote the Hugo site skeleton and the GitHub Actions workflow, reusing the setup from my HW4 site. It built the plan-versus-actual and Stage 1 versus Stage 2 tables from my own plan files and `comparison.md`, and it wrote first drafts of a few sentences, such as parts of the Process tradeoffs paragraph, which I reviewed and kept or changed. It also suggested the experiments behind the Evidence section (removing the `redirectGuestsTo` line, sending requests with and without the `Accept` header, and reading the Laravel log) and it checked my drafts against my results and files. For example, I first wrote that an empty title returns 422, and Claude had me check my test script, which showed 400.

I ran every command and every experiment myself in my own terminal, and the results on the Evidence page are what I observed. The explanations and answers on these pages are written from my own results and my own work on HW3 and HW4, and Claude corrected facts and put them into the page layout.

The HW3 and HW4 projects that I use as evidence were also built with Claude's help. The AI assistance for each project is described in its README: [HW3 README](https://github.com/jcramer777/hw5-quality-software/blob/main/evidence/hw3/README.md) and the Credits and AI assistance section of the [HW4 README](https://github.com/jcramer777/Josh-Cramer-Repo-CSC640/blob/main/README.md).
