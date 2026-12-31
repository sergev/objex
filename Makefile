# Thin wrapper around CMake.
BUILD ?= build
NPROC ?= $(shell sysctl -n hw.ncpu 2>/dev/null || nproc)

all:
	cmake -S . -B $(BUILD)
	cmake --build $(BUILD) --parallel $(NPROC)

test: all
	ctest --test-dir $(BUILD) --output-on-failure

# Rewrites tests/golden/ from the current compiler's output.
golden: all
	UPDATE_GOLDEN=1 $(BUILD)/tests/objc_abi_tests

# Times of message sends, by what the runtime makes of them.
bench: all
	cmake --build $(BUILD) --target bench

docs:
	$(MAKE) -C docs

clean:
	rm -rf $(BUILD)
	$(MAKE) -C docs clean

.PHONY: all test golden bench docs clean
