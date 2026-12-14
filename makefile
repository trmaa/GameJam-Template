#
# GameJam Template
#
# makefile --
#
# It compiles source into binaries for multiple platforms, linked with
# RayLib!!
#
# Supported languages (you can mix- if respecting the C ABI-):
#	GNU x86-64 ASM, C, and C++
#
# Supported targets:
#	Linux x86_64, and Windows x86_64
#
# (For now)
# - Next languages to be added will be: Go, and Rust
# - Next targets to be added will be: Linux ARM64, and Linux i386
#
# Copyright (C) Pablo T. Marin 2026
# License: GPL 2.0
#

name = game

ccf := -w -I./.lib/ -I./include/
ccf += -Wno-implicit-int -Wno-implicit-function-declaration
ccf += -Wno-builtin-declaration-mismatch

ldf :=

targ ?= linux-x64

targs := linux-x64 win-x64
ifeq ($(filter $(targ),$(targs)),)
        $(error Invalid target '$(targ)'. Use one of: $(targs))
endif

include $(targ).mk

#
# if compiling FROM windows just add (and hopefully die):
# cc = <path to gcc.exe from MinGW>
# ld = <path to gcc.exe from MinGW>
# as = <path to gcc.exe from MinGW> -c
#

src_s = $(wildcard src/*.s)
src_c = $(wildcard src/*.c)
src_cc = $(wildcard src/*.cc)

hdr = $(wildcard include/*)

obj := $(src_s:src/%.s=.obj-$(targ)/%.o)
obj += $(src_c:src/%.c=.obj-$(targ)/%.o)
obj += $(src_cc:src/%.cc=.obj-$(targ)/%.o)

all: $(out)

$(out): $(obj)
	@echo -e '\e[36mLD $@\e[0m'
	@$(ld) $^ -o $@ $(ldf)
	@echo 'target: $(targ)'

.obj-$(targ)/%.o: src/%.s makefile $(targ).mk | .obj-$(targ)
	@echo -e '\e[33mAS $<\e[0m'
	@$(as) $< -o $@ $(ccf)

.obj-$(targ)/%.o: src/%.c $(hdr) makefile $(targ).mk | .obj-$(targ) # updates if typedefs change
	@echo -e '\e[32mCC $<\e[0m'
	@$(cc) -c $< -o $@ $(ccf) -std=c11

.obj-$(targ)/%.o: src/%.cc $(hdr) makefile $(targ).mk | .obj-$(targ)
	@echo -e '\e[35mCXX $<\e[0m'
	@$(cc) -c $< -o $@ $(ccf) -lstdc++ -std=c++23 2>/dev/null # C++ needs tu shut the fuck up

.obj-$(targ):
	@echo -e '\e[45mMD .obj-$(targ)\e[0m'
	@mkdir -p .obj-$(targ)

.PHONY: all clean run list-targets commit

run: $(out)
	@echo -e '\e[42mRUN $(out)\e[0m'
	@./$(out)

clean:
	@echo -e '\e[41mRM .obj-$(targ) $(out)\e[0m'
	@rm -rf .obj-$(targ) $(out)

list-targets:
	@for t in $(targs); do echo $$t; done

commit:
	git add .
	git commit -m "auto"
	git push
