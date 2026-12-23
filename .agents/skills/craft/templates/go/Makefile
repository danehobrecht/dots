# make builds the program for this machine. make dist builds every platform into dist/.
NAME = $(notdir $(CURDIR))
PLATFORMS = darwin/arm64 darwin/amd64 linux/arm64 linux/amd64 windows/arm64 windows/amd64
LINT = github.com/golangci/golangci-lint/v2/cmd/golangci-lint@v2.16.0

# build also turns on the git hook in .githooks/, which runs make audit before each commit.
build:
	go build -o $(NAME)
	@git config core.hooksPath .githooks || true

# audit runs every check: no Go file longer than MAX_LINES, golangci-lint with
# the limits in .golangci.yml, and the tests. Split a file that is too long into
# smaller ones that each do one thing. The first run builds golangci-lint.
MAX_LINES = 300
audit:
	@wc -l *.go | awk '$$2 != "total" && $$1 > $(MAX_LINES) { print $$2 ": " $$1 " lines, over $(MAX_LINES)"; bad = 1 } END { exit bad }'
	go run $(LINT) run
	go test ./...

dist:
	rm -rf dist
	for t in $(PLATFORMS); do \
		os=$${t%/*}; arch=$${t#*/}; \
		name=$(NAME)-$$(echo $$os | sed s/darwin/macos/)-$$arch; \
		[ $$os = windows ] && name=$$name.exe; \
		CGO_ENABLED=0 GOOS=$$os GOARCH=$$arch go build -trimpath -ldflags '-s -w' -o dist/$$name || exit 1; \
	done

.PHONY: build audit dist
