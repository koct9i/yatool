YA_MAKE = ./ya make
YA_MAKE += -T --no-emit-status --show-extra-progress --stat
YA_MAKE += --build=release
YA_MAKE += $(if ${PLATFORM},--target-platform=${PLATFORM})
YA_MAKE += $(if ${INSTALLDIR},--install=${INSTALLDIR})

all: ya-bin test_tool

all-arch:
	make all PLATFORM=default-linux-x86_64 INSTALLDIR=bin/default-linux-x86_64
	make all PLATFORM=default-linux-aarch64 INSTALLDIR=bin/default-linux-aarch64

ya-bin:
	${YA_MAKE} devtools/ya/bin/

test_tool:
	${YA_MAKE} devtools/ya/test/programs/test_tool/bin/
