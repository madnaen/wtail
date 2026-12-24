WANGC  ?= wangc
PREFIX ?= $(HOME)/.local/bin

.PHONY: all build install test clean

all: build

build:
	$(WANGC) build --strip src/wtail.wg -o wtail

install: build
	mkdir -p $(PREFIX)
	cp wtail $(PREFIX)/wtail

clean:
	rm -f wtail

test: build
	@sh tests/smoke.sh
