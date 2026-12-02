# OpenBench builds with a target-less `make -j EXE=... CXX=g++`: embed the bundled net, and build
# akimbo's own AVX2 release binary (`make release`), the one an AVX2 machine like CCRL's i7-4770K runs.
EVALFILE ?= resources/net.bin
export EVALFILE

EXE = akimbo

ifeq ($(OS),Windows_NT)
	NAME := $(EXE).exe
	OLD := akimbo-0.$(VER).0.exe
	AVX2 := akimbo-0.$(VER).0-avx2.exe
else
	NAME := $(EXE)
	OLD := akimbo-0.$(VER).0
	AVX2 := akimbo-0.$(VER).0-avx2
endif

rule:
	cargo rustc --release -- -C target-cpu=x86-64-v2 -C target-feature=+avx2 --emit link=$(NAME)

datagen:
	cargo rustc --release --features=datagen -- -C target-cpu=native --emit link=$(NAME)

release:
	cargo rustc --release -- --emit link=$(OLD)
	cargo rustc --release -- -C target-cpu=x86-64-v2 -C target-feature=+avx2 --emit link=$(AVX2)