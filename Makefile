# SPDX-FileCopyrightText: Copyright Logically Magic Inc. <hello@logicallymagic.com>
# SPDX-FileCopyrightText: Copyright Hamid Jahanzad <Hamid@Jahanzad.com>
# SPDX-FileCopyrightText: Copyright Contributors to the Bank8:OpenCore
# SPDX-License-Identifier: Apache-2.0

# Makefile — openfin8-core (lib repo, RS §4.5)
#
# Self-contained dev controls for THIS lib. Sources the root .env for
# fleet env, guarantees the dev infra, and uses an ABSOLUTE
# Binary paths are enrollment-recorded (BINPATH-1: captain:binary:{service_type}).
SHELL := /bin/bash
CARGO ?= cargo
GROUPNAME := openfin8
RELEASE ?=

.PHONY: help build test lint tag clean

help: ## Show this help
	@echo "openfin8-core (open-finance core lib)"
	@grep -E '^[a-z-]+:.*?## .*$$' $(MAKEFILE_LIST) | awk 'BEGIN {FS = ":.*?## "}; {printf "  \033[36m%-12s\033[0m %s\n", $$1, $$2}'

build: ## Build the crate (dev profile; RELEASE=--release for release)
	@$(CARGO) build $(RELEASE)

test: ## Run the test suite
	@$(CARGO) test $(RELEASE)

lint: ## cargo fmt -- --check
	@$(CARGO) fmt -- --check

tag: ## Print this lib's pin tag (RS §7.1: openfin8-vX)
	@v=$$(awk -F'"' '/^version = /{print $$2; exit}' Cargo.toml); \
	if [ "$(GROUPNAME)" = "sentin8" ]; then echo "sdk-v$$v"; else echo "$(GROUPNAME)-v$$v"; fi

clean: ## cargo clean
	@$(CARGO) clean
	@rm -rf .run .run/logs .tmp
