KEYIMAGE_PKG := github.com/workman-layout/workman-tools/keyimage/cmd
KEYIMAGE_REF := cf3acc9a0380c84ecfde40b1bea450d3df14a71a

.PHONY: all

all: workman_layout.svg

workman_layout.svg: Makefile
	go run $(KEYIMAGE_PKG)@$(KEYIMAGE_REF) -keyboard ansi -layout workman -o $@
