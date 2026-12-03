FOLDER := pitch
all := libpitch test_pitch
SONAME-libpitch := libtransp
INSTALL_BIN :=
PC_FILES := pitch.pc

libpitch-obj-y := src/token.o src/parse.o src/render.o src/music.o
LDLIBS-test_pitch := -L./lib -lpitch

WASM_SRCS := src/token.c src/parse.c src/render.c src/music.c src/libpitch.c npm/wasm/pitch_wasm.c
WASM_GLOBAL_BASE := 1245184
WASM_EXTRA_CFLAGS := -Iinclude/pitch -Iinclude -Isrc

include ttypt/include.mk

CFLAGS += -I./include/pitch -I./include -I./src $(EXTRA_CFLAGS)

lib/libtransp.a: lib/libpitch.a
	ln -sf libpitch.a $@

all: lib/libpitch.a lib/libtransp.a

test: all
	LD_LIBRARY_PATH=./lib ./bin/test_pitch

.PHONY: all test
