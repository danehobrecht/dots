---
name: localhost
description: Serve the current project's website locally and give its URL.
disable-model-invocation: true
---

Serve the website in the current directory and open it in a browser.

1. If a dev server for this project is already running, use it.
2. Otherwise start one in the background, using the first that applies:
   - `package.json` has a `dev` script: `npm run dev`. Run `npm install` first if `node_modules` is missing.
   - `package.json` has a `start` script: `npm start`.
   - An `index.html` is in the directory or in `public/`: `python3 -m http.server 8000` from that directory.
   - None of these: say what you found and stop.
3. Read the server's output for its URL. Wait until `curl -s -o /dev/null <url>` succeeds.
4. If `open` exists, run `open <url>`.
5. Reply with the URL in one line.
