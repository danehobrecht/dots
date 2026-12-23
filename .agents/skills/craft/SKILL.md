---
name: craft
description: How Dane makes things. What every project shares, then our checklist and config templates for building and running a small-business website, then the same for a local program such as a command-line tool. Load it to start a new project (copies `templates/`), audit an existing site or program against it, or check one before launch or release. It writes no document of its own.
---

You pay for care, not code.

How we make things, all of it, in one list: General, for every project, then Websites, then Local programs. Each line is a thing we decided or measured; the reasons are short or left out. Nothing here repeats what a tool's documentation or general knowledge already says (commands, flags, standard tags, how a service works): that changes, so look it up fresh when needed, and keep it out of this file. `templates/` holds the real config files. A new project starts with "New project" at the end of its section.

## General

### Tools

- Mac (Apple Silicon) running a Lima aarch64 Ubuntu VM. The repo folder is shared, so the Mac browser and the VM see the same files at once.
- Edit in Vim. Claude Code with the skills below. Terse replies; code, commits, and docs in plain full prose.
- `make` is the way in, with as few commands to remember as possible: one that runs every check, not one for each. A comment on any that is not plain.
- Few dependencies. Each one has to earn its place.

### Limits

- A linter with hard limits keeps code written by an agent readable: Biome for websites, golangci-lint for Go.
- The same limits everywhere: cognitive complexity 15, 50 lines per function, 4 parameters, 4 levels deep.
- Every finding is an error, so a change either passes or it does not. A rule turned off carries its reason in a comment.
- Never `--no-verify`. Never loosen a rule without asking. Fix failures at the cause.
- When a limit is hit, split by meaning: one file or function per job.
- Exact version pins; update deliberately.

### Refactoring

- A refactor is its own step, never hidden inside a new feature.
- Keep a build of the old version, and compare the two on the same input. Look hardest where the tests do not reach.

### Tests

- Test for truth, not only for crashes: check answers against a second source that is known to be right.
- Work out the expected answer before running the code. An answer copied from the program can write a bug down as correct.
- Sweep the simple cases, every pair of them, before the clever ones.
- Break the code on purpose once, to see the new test fail.

### Documents

- Code and docs written to be read by the next person: small, plain, commented with the why.
- `README.md` is short: what it is, how to set it up, how to use it.
- A guide is written like Kernighan and Ritchie: a preface says what the thing is and what the reader will build, the first example is as small as it can be, and each section adds one idea.
- Say how to do a thing before the reader needs it.
- Every example in a document is run by a test.
- Three good examples, simplest first, rather than a dozen.

### Work

- Plan, critique the plan (`/critique`), settle it, then build when told to start.
- `PRIMARY/` holds sources as they came. `SECONDARY/` holds what agents write. Never commit the contents of `SECONDARY/`, or a source that is private or under copyright.
- One project document, `SECONDARY/HANDOFF.md`, written with `/handoff` and read with `/flood`.
- Commit or push only when asked.

### Skills

- `critique`: before building a plan of any size.
- `claude`: when writing a project's `CLAUDE.md`.
- `handoff` and `flood`: write and read the project document.
- `run`: start the app and look at a change.
- `code-review`: before pushing a larger change.
- `stale`: before a release, to correct the figures in the documents.

## Websites

### Case: unibarandgrill.com (December 2026)

- Domain registered, first commit, and site live: November 21, 2026. Search Console verified December 3. On Google's first page for the bar's name within days.
- 36 commits over 9 working days to the current site.
- Lighthouse, phone on a slow connection: performance 93, accessibility 100, best practices 100, SEO 100.
- First contentful paint 0.9 s, total blocking time 0 ms, layout shift 0.
- 14 requests, 544 KiB, nearly all of it images. HTML 17 KiB gzipped. No framework JavaScript.
- 2 runtime dependencies (`astro`, `sharp`), 3 dev tools, all pinned to exact versions.
- Build 0.7 s. `make audit` (every check) 16 s.
- Hosting $0 a month. Domain $14 the first year, $22 a year after.
- Every function at most cognitive complexity 15, 50 lines, 4 parameters, 4 levels deep. Every source file at most 300 lines.
- 32 keyboard stops on desktop, 29 on phone, each with a visible, even focus ring.

### Environment

- Node pinned in `.node-version`; the host builds with the same version.
- Dev server on all interfaces, port 3000, so the Mac reaches the VM.
- Playwright's headless Chromium in the VM for screenshots, keyboard walks, and Lighthouse. Arial installed in the VM so screenshots match a Mac.
- Cloudflare's `cf` CLI installed globally, never inside a project, so it stays out of `package.json`.

### Stack and architecture

- Static site (Astro, static output). No client UI framework; small vanilla scripts only where needed.
- One page when the content fits on one page: one URL to share, nothing thin.
- Every business fact in one JSON file (`src/data/site.json`), read by the page, the footer, and the structured data. Never hard-coded in templates.
- Plain JS modules in `src/lib/`, one job each; logic with dates or rules gets `node --test` tests.
- Things that change over time (events, hours) computed in the browser in the business's time zone (`Intl.DateTimeFormat` with `timeZone`), with date math through `Date.UTC` so DST never skips a day. No redeploy needed for "today".
- Content the client updates (flyers) is just files named by date or weekday; a bad name fails the build, so the live site keeps its last good version.
- Service worker: pages network first (never stale), assets stale-while-revalidate, registered only in production.
- Real 404 page in the same layout.
- `<noscript>` fallback that still gives the phone number.
- Section links leave no `#anchor` in the address (`history.replaceState` on `hashchange` and `load`), so a refresh stays put.
- An inquiry form, when wanted, posts to a free form service (Web3Forms) that emails the domain's address, and still posts without JavaScript. A backend that sends mail costs money on Cloudflare.

### Hosting, platforms, cost

- We own every account (GitHub, Cloudflare, registrar); the client relies on us. Hand over docs and access on exit.
- GitHub private repo, branches `dev` (work) and `main` (live).
- Cloudflare Pages, Git-connected, free: `main` deploys production in about two minutes, `dev` a `noindex` preview.
- Cloudflare DNS, free plan, DNSSEC on. Bare domain 301 to `www` (Single Redirect rule); `www` canonical.
- Registrar picked on price (Squarespace, first-year discount). Domain cost passed through to the client.
- No paid services, no trackers, no third-party requests at runtime.
- Licenses checked: fonts self-hosted under the SIL Open Font License (Archivo); system fonts used through `local()`, never shipped; brand icons from simple-icons (CC0); photos only from the client, rights confirmed.
- An old domain the client lost: recover it, 301 every old path to the new home page, then Search Console "Change of address".
- A domain that sends no mail is locked down: `v=spf1 -all`, a null DKIM (`_domainkey` `v=DKIM1; p=`), and DMARC `p=reject` with strict alignment, so nobody can send as it.
- Mail on the domain, when wanted: our iCloud+ (Custom Email Domain) hosts the addresses and forwards them to one central inbox, which replies through `smtp.mail.me.com`. iCloud sends only for a domain whose MX points to it, so it cannot share the domain with Cloudflare Email Routing. Cloudflare Email Sending needs Workers Paid to reach any recipient; Gmail's own SMTP fails strict DMARC.
- A domain with mail is locked down too: SPF `include:icloud.com -all`, DMARC `p=reject` with strict alignment, reports to Cloudflare's DMARC Management. Any new sender (a newsletter, a booking tool) is authenticated for the domain before it sends.
- Every DNS or mail change is checked on the live system (`dig`, a real message), not in a dashboard.

### Code quality

- `make audit` is the one command: file length, Biome, build, html-validate, tests, Lighthouse CI. About 15 to 25 seconds.
- Git pre-commit hook runs `make audit`; `npm install` turns the hook on (`prepare` script). `make deploy` runs it again before pushing.
- Biome (`templates/biome.jsonc`): every rule group on as errors, plus:
  - cognitive complexity 15, 50 lines per function, 4 parameters, 4 nested blocks;
  - CSS selectors at most 3 classes and 1 id;
  - `useBaseline` "newly available" (no CSS a current browser lacks);
  - naming conventions, kebab-case or PascalCase file names;
  - formatting: 2 spaces, 120 columns, single quotes;
  - rules for frameworks not in use turned off by domain;
  - the few rules turned off each carry their reason in a comment.
- 300-line limit on every source file of any type (`make lines`; Biome's own counts only JS).
- html-validate on the built HTML (`templates/htmlvalidate.mjs`): `recommended` and `document` presets, name patterns, no unknown elements, SRI on anything from another site.
- `make fix` is the only command that edits files.

### SEO and structured data

- One shared `<head>` with the standard tags, Open Graph, and a canonical URL. Title "Name | City".
- Description says what the place is and how long it has been there, in the words people search. A generic "this week's events" description was ignored by Google.
- `robots.txt` with the sitemap. `sitemap.xml` with `lastmod` set to the build date, so every content deploy invites a recrawl.
- JSON-LD `@graph` built from the facts file: `WebSite` and the most specific `LocalBusiness` subtype, linked by `@id`, with every fact the facts file holds. `sameAs` lists the socials and the Google Business Profile as `https://maps.google.com/?cid=<cid>` (the stable form).
- Validate with validator.schema.org and Google's Rich Results Test.
- Google Search Console: domain property, made under the Google account that will keep it. Request indexing of the home page, submit the sitemap.
- Off-site is the biggest local factor: a claimed, complete Google Business Profile, plus Apple Business Connect, Yelp, and the socials, all with the same name, address, and phone.
- `data-nosnippet` on text Google must never quote (the no-JavaScript note).

### Performance

- Lighthouse CI budget (`templates/lighthouserc.json`): performance 90+, accessibility, best practices, and SEO 100, as a phone on a slow connection.
- Images through `sharp` at build time: WebP, sized to their largest display, `loading="lazy"` below the fold, explicit `width` and `height` (layout shift 0).
- Generated art (star fields) drawn by a seeded script into small tiles, byte-identical on every run.
- Fonts self-hosted, WOFF2, preloaded, `font-display: swap`.
- No framework runtime; scripts inline and small. Animations in CSS, paused off screen, still under `prefers-reduced-motion`.

### Accessibility

- WCAG 2.2 AA. Lighthouse accessibility 100 and html-validate on every commit.
- Body text off-white on dark navy, AA contrast; bright accent colors only for large headings.
- Keyboard walk before launch, on desktop and phone widths:
  - Tab reaches every control in order; nothing hidden is reachable;
  - every stop shows a visible ring (`:focus-visible`, 3px, offset 3px);
  - controls packed inside a frame get the ring inside their edge, so it is even on all sides;
  - menus and dialogs close on Escape and return focus to the button that opened them;
  - tab lists switch with the arrow keys and wrap;
  - a focused card in a scroll-snap row scrolls itself into place.
- Native elements first: `<dialog>`, `<details>`, `popover`, real buttons and links.
- Every image has alt text. Client-uploaded flyers get theirs from OCR (Apple Vision on the Mac, `make alt`), or a generated date-based one.
- Logos in links: `user-select: none`, `draggable="false"`, and a covering `::after` so Safari's Live Text cannot select them.

### Design

- Skill: `frontend-design` before any visual work.
- The direction comes from the client's own material (logo, sign, a reference photo), never a template.
- Palette sampled from the logo into CSS custom properties; type matched to the logo's lettering.
- Caps belong to the sign (logo, name, frames). Everything people read or tap is sentence case. No tracked-out labels, no arrows on links.
- Motion answers the visitor (scroll, tap). Only one or two things move on their own, and they are physically plausible.
- No vibe-coded tells: no marquees, glints, glossy reflections, gradient text, emoji labels, pulsing badges, stock photos.
- One spacing rhythm between every section, measured.
- Balance: things side by side form one group, centered on the page, with equal space left and right of what is visible (`auto` or capped columns, `justify-content: center`). No unevenness for its own sake.
- Section order follows the visitor (who, what, see it, choose, book); the header and footer links mirror it.
- The first view fits the window at every size, measured in WebKit and Chromium from 320 by 600 to 2560 by 1340.
- Content stops widening at a set width; the root font size steps up on very large displays.
- Headings and leads are `width: fit-content`, so a selection highlights only the words.
- The page background matches the header, so pulling past the top shows no seam.
- One line-icon set; brand marks are the real ones (simple-icons), in one color.
- No synthesized bold on a single-weight font; a thin text stroke if it must be heavier.
- Never invent content: no made-up reviews, quotes, hours, or photos. Leave a section out until the real thing arrives.
- Pixel checks in headless Chromium at 1x, 2x, and fractional ratios: no hairline seams (fills beside frames spread 1px), no dark divider next to a bright fill, rings even.
- Iterate on localhost one short list at a time; when a change is worse, go back to the version the client praised. Final check on a real iPhone.
- Favicon from the logo's own letters and frame, centered.

### Client workflow

- `README.md`: setup, what each check does, and how the client updates content with no terminal.
- Client sends material by text; it is kept verbatim in `PRIMARY/`. Generated documents go in `SECONDARY/`. Primary outranks secondary. The old site is used for facts only.
- The client updates content with no terminal: upload a file on github.com, the site rebuilds.
- We update weekly content with `make flyer` (commits only the content folder, audits, deploys).
- `make deploy`: merge `origin/main` (client uploads), audit, move `main` to `dev`, push both, confirm on the live site.

### Business and records

- Fair, fixed prices: $2,000 setup, then $200 a month with a written scope (hosting oversight, weekly content updates, small fixes). No hourly billing. Month to month, 30 days' notice either way. (UBG, the first client: $300 setup.)
- Pass-through costs (domain, any paid hosting) reimbursed at cost.
- `/recordkeep`: one CSV ledger per tax year for all client work, receipts filed beside it, recurring charges listed and checked each run, shared costs (internet, phone, Claude) split by use. Kept outside every repo.

### Skills

- `frontend-design`: before any visual work.
- `recordkeep`: every payment and expense.
- `cloudflare:web-perf` (Cloudflare's plugin): when performance drops below budget, to trace why with Chrome DevTools.

### New project

1. Copy `templates/`: `biome.jsonc`, `htmlvalidate.mjs` as `.htmlvalidate.mjs`, `editorconfig` as `.editorconfig`, `lighthouserc.json`, `Makefile`, `githooks/pre-commit` as `.githooks/pre-commit`, `CLAUDE.md`.
2. In `package.json`: `"prepare": "git config core.hooksPath .githooks || true"`, `"test": "node --test"`, and exact dev pins: `npm install -D -E @biomejs/biome html-validate @lhci/cli`.
3. In `biome.jsonc`, set the framework domains the site uses to `"all"`.
4. In `lighthouserc.json`, list the pages to audit in `url` (leave out `noindex` pages such as 404).
5. Facts file first, then the page. Then run every section above as a checklist.

## Local programs

### Shape

- One binary, built from one small module. Go: it builds for every platform from any of them.
- The standard library first. One small dependency at most, and only for what the library cannot do.
- Data files the program needs are built into the binary (`go:embed`), so there is nothing else to install.
- Files are split by job, such as reading, arithmetic, and the prompt.

### Behavior

- Run alone at a terminal, it opens a prompt. Given a file, it runs the file. Given a pipe, it reads the pipe.
- As few commands and options to remember as possible. No subcommand for what the program can do on its own, and no option nobody asked for.
- Answers go to standard output; prompts and errors go to standard error. So output sent to a file holds only answers.
- It exits 0 when it worked, 1 on an error, and 2 when it was called the wrong way.
- An error says what is wrong and what to type instead, in plain words. In a file, it names the line and shows it.
- Nothing runs forever. Depth, steps, and size have limits, and reaching one is an ordinary error.
- Help fits on one screen and points to the guide.

### Checks

- `make` builds, and `make dist` builds every platform. `make audit` is every check: file length, lint, tests.
- A git pre-commit hook runs `make audit`; `make` turns the hook on.
- 300-line limit on every Go file.
- golangci-lint (`templates/go/golangci.yml`): the standard linters, the limits above, and `gofmt`. Test functions may be long, because their tables are.
- `make audit` runs one pinned version of it through `go run`, so there is nothing to install.
- Most tests are one table: input, exact output, exact error.
- A truth test tries every pair of simple values with every operation, against the standard library's answers.
- A fuzz test finds crashes and hangs. It never finds a wrong answer, so it does not replace the truth test.
- Every output that can be typed back in is, and must give the same value.
- The prompt is tested too: a test types the keys and reads a small screen it keeps itself. A pseudo-terminal shows the real thing.
- The command line is tested by running the program itself: output, errors, and exit codes.

### New project

1. Copy `templates/go/`: `golangci.yml` as `.golangci.yml`, and `Makefile`. Copy `templates/githooks/pre-commit` as `.githooks/pre-commit`, and `templates/CLAUDE.md`.
2. Write the smallest program that does something, and its first line in the test table.
3. `make` and `make audit` pass before anything else is added.
4. Run every section above as a checklist before a release.
