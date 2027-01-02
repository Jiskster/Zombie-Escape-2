GIT_COMMIT := $(shell git rev-parse HEAD)
GIT_COMMIT_SHORT := $(shell echo "$(GIT_COMMIT)" | head -c 7)

DATE := $(shell date +%m-%d-%Y)

BUILD_NAME := ze2_build-$(DATE)-$(GIT_COMMIT_SHORT).pk3
BUILD_PATH := $(abspath bin/$(BUILD_NAME))

.PHONY: build nohash
	
build:
	rm -rf .build
	mkdir -p bin
	mkdir -p .build
	cp -r src/* .build/
	echo 'return "$(GIT_COMMIT)"' > .build/Lua/game/version.lua
	cd .build && touch -t 197010100001.00 . * && zip -FSr -r9 "$(BUILD_PATH)" * -X -x *.git* *.dbs* *.autosave* *.backup*
	rm -rf .build