# Local programs

## Shape

- One binary, built from one small module. Go: it builds for every platform from any of them.
- The standard library first. One small dependency at most, and only for what the library cannot do.
- Data files the program needs are built into the binary (`go:embed`), so there is nothing else to install.
- Files are split by job, such as reading, arithmetic, and the prompt.

## Behavior

- Run alone at a terminal, it opens a prompt. Given a file, it runs the file. Given a pipe, it reads the pipe.
- As few commands and options to remember as possible. No subcommand for what the program can do on its own, and no option nobody asked for.
- Answers go to standard output; prompts and errors go to standard error. So output sent to a file holds only answers.
- It exits 0 when it worked, 1 on an error, and 2 when it was called the wrong way.
- An error says what is wrong and what to type instead, in plain words. In a file, it names the line and shows it.
- Nothing runs forever. Depth, steps, and size have limits, and reaching one is an ordinary error.
- Help fits on one screen and points to the guide.

## Checks

- `make` builds, and `make dist` builds every platform. `make audit` is every check: file length, lint, tests.
- A git pre-commit hook runs `make audit`; `make` turns the hook on.
- 300-line limit on every Go file.
- golangci-lint (`assets/go/golangci.yml`): the standard linters, the limits above, and `gofmt`. Test functions may be long, because their tables are.
- `make audit` runs one pinned version of it through `go run`, so there is nothing to install.
- Most tests are one table: input, exact output, exact error.
- A truth test tries every pair of simple values with every operation, against the standard library's answers.
- A fuzz test finds crashes and hangs. It never finds a wrong answer, so it does not replace the truth test.
- Every output that can be typed back in is, and must give the same value.
- The prompt is tested too: a test types the keys and reads a small screen it keeps itself. A pseudo-terminal shows the real thing.
- The command line is tested by running the program itself: output, errors, and exit codes.

## New project

1. Copy `assets/go/`: `golangci.yml` as `.golangci.yml`, and `Makefile`. Copy `assets/githooks/pre-commit` as `.githooks/pre-commit`.
2. Write the smallest program that does something, and its first line in the test table.
3. `make` and `make audit` pass before anything else is added.
4. Run General in `SKILL.md` and every section above as a checklist before a release.
