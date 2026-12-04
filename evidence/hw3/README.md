# HW3: One Todo App, Three Ways

Josh Cramer, CSC 640. The same Todo app built in JavaScript, TypeScript, and React + TypeScript.

Behaviors in every app: F1 add a todo, F2 display the list, F3 mark complete or incomplete, F4 delete one todo, F5 **Clear Completed** (removes only completed todos). Empty or whitespace-only todos are rejected. Todos are kept in memory in an array (no persistence).

## 1. JavaScript Todo

- **Folder:** `javascript-todo/`
- **Prerequisites:** a modern web browser. No Node.js needed.
- **Install / build:** none.
- **Run:** open `javascript-todo/index.html` in a browser (double-click it, or from a terminal: `explorer.exe javascript-todo/index.html` on WSL, `xdg-open` on Linux, `open` on macOS).
- **Screenshot:** ![JavaScript Todo](javascript-todo/screenshot.png)  
  After clicking Clear Completed: ![After clearing](javascript-todo/screenshot-after-clear.png)

What I added to the course example: the **Clear Completed** button (`index.html`) and the `clearCompleted` function with its click listener (`app.js`).

## 2. TypeScript Todo (`typescript-todo/`)

- **Folder:** `typescript-todo/` (`app.ts`, `index.html`, `style.css`, `tsconfig.json`, `package.json`, `package-lock.json`)
- **Prerequisites:** Node.js 22 and npm 9 (tested with Node v22.22.1 and npm 9.2.0 on Ubuntu/WSL), and a web browser.
- **Install:** `cd typescript-todo && npm install`
- **Build:** `npm run build` (compiles `app.ts` to `app.js` in the same folder with `strict` mode on; it must finish with no errors)
- **Run:** open `typescript-todo/index.html` in a browser (from WSL: `explorer.exe index.html`).
- **Screenshot:** ![TypeScript Todo](typescript-todo/screenshot.png)
  After clicking Clear Completed: ![After Clear Completed](typescript-todo/screenshot-after-clear.png)

What I changed from the course example: added **Clear Completed** (button in `index.html`, `clearCompleted` function and listener in `app.ts`); replaced every `as` type assertion with a small `getElement` helper that checks the element exists and has the right type; added null checks for list items; and added explicit types to the remaining parameters.

## 3. React + TypeScript Todo (`react-todo/`)

- **Folder:** `react-todo/` (`App.tsx`, `main.tsx`, `components/`, `App.css`, `index.html`, `vite.config.ts`, `tsconfig.json`, `package.json`, `package-lock.json`)
- **Prerequisites:** Node.js 22 and npm 9 (tested with Node v22.22.1 and npm 9.2.0 on Ubuntu/WSL), and a web browser.
- **Install:** `cd react-todo && npm install`
- **Run:** `npm run dev`, then open the address it prints (`http://localhost:5173/`). Press Ctrl+C to stop the server.
- **Type check (optional):** `npx tsc --noEmit` (prints nothing when there are no errors).
- **Screenshot:** ![React Todo](react-todo/screenshot.png)
  After clicking Clear Completed: ![After Clear Completed](react-todo/screenshot-after-clear.png)

What I changed from the course example: added **Clear Completed** (the `clearCompleted` function and a button in `App.tsx`, since `App` owns the todos state); and removed a dangling `"references"` entry in `tsconfig.json` that pointed at a `tsconfig.node.json` file the example did not include, so `tsc` type-checks cleanly. `npm install` reports 2 audit warnings from the example's pinned dev dependencies; I did not change the versions.

## Sources and AI assistance

- **Course examples:** `nkuase/csc640`, `code/2 High level languages - Todo app/` (JavaScript, TypeScript and React Todo apps) and the lesson "High-Level Programming with JavaScript, TypeScript, and React (Todo App)". The JavaScript app starts from the course example.
- **AI assistance:** Claude (Anthropic) helped with this assignment. It explained the course example code and the concepts, gave me the terminal commands I ran, and drafted the README. In the JavaScript app I wrote the `clearCompleted` function and button myself; Claude drafted the TypeScript version (the `getElement` null-check helper that replaces `as` assertions, typed parameters, `clearCompleted`) and the React `clearCompleted` and button, and I applied, built, ran and tested them. I ran all three apps, took the screenshots, and found and fixed the dangling `tsconfig.node.json` reference in the React example. Claude also helped me draft the Assignment 1 written answers from my own app details and experiments (the `completed: false` build error and the `todoInputX` console error); I edited them and can explain them.
- I can explain every line I submitted.
