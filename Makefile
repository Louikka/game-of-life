BUILD_DIR := build

CC := gcc -std=c99
CFLAGS := -O2 -Wall -Wextra

SRC := $(wildcard src/*.c)

default: mkdir
	$(CC) $(CFLAGS) \
	$(SRC) -o ./$(BUILD_DIR)/game \
	$(shell pkg-config --cflags --libs --static sdl3 sdl3-ttf) \
	-static -lstdc++

.PHONY: mkdir
mkdir:
ifeq ($(OS),Windows_NT)
	if not exist "./$(BUILD_DIR)/" mkdir "./$(BUILD_DIR)"
else
	mkdir -p ./$(BUILD_DIR)
endif
