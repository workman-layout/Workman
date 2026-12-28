KEYIMAGE_PKG := github.com/workman-layout/workman-tools/keyimage/cmd
KEYIMAGE_REF := v1.0.0

.PHONY: all

all: workman_layout.svg

workman_layout.svg: Makefile
	go run $(KEYIMAGE_PKG)@$(KEYIMAGE_REF) -keyboard ansi -layout workman -o $@
