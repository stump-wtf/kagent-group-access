# kagent-group-access
#
# The targets CI runs, so what passes here passes there. `make check` is the
# gate: gofmt, go vet and the tests.
#
# @joestump 12/17/2026 - Added with the repository.

GO      ?= go
BIN_DIR := bin

.PHONY: all build check lint fmt vet test clean

all: build check

build:
	CGO_ENABLED=0 $(GO) build -trimpath -ldflags "-s -w" -o $(BIN_DIR)/kagent-group-access .

check: lint test

lint: fmt vet

fmt:
	@unformatted=$$(gofmt -l $$(git ls-files '*.go')); \
	if [ -n "$$unformatted" ]; then \
		echo "gofmt would reformat:"; echo "$$unformatted"; exit 1; \
	fi

vet:
	$(GO) vet ./...

# -count=1 keeps Go's test cache out of the gate.
test:
	$(GO) test -count=1 ./...

clean:
	rm -rf $(BIN_DIR)
