CC := /usr/bin/clang
CFLAGS := -Wall -Wextra -Werror -O2
FRAMEWORKS := -framework CoreFoundation -framework DiskArbitration -framework IOKit

sdcard-sleep-guard: sdcard-sleep-guard.c Makefile
	$(CC) $(CFLAGS) $(FRAMEWORKS) $< -o $@

.PHONY: check lint clean

check: sdcard-sleep-guard lint

lint: sdcard-sleep-guard.c
	$(CC) $(CFLAGS) --analyze -Xanalyzer -analyzer-werror -Xanalyzer -analyzer-output=text $<
	actionlint

clean:
	rm -f sdcard-sleep-guard
