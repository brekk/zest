BUILD_DIR := ./build
SOURCES := ./src
EXEC := zest

DEPS := $(foreach dir, $(SOURCES), $(wildcard $(dir)/*))


$(BUILD_DIR)/$(EXEC): $(DEPS)
	mkdir -p $(dir $@)
	echo "compiling! - zest"
	madlib compile -i src/tools/Zest.mad -t llvm -o $@
	echo "built! - zest"

README.md: madlib.json
	pilcrow -i README.md --repo brekk/zest --auto


src/Version.mad: madlib.json
	cat madlib.json | jq ".version" | sed '1s@^@export VERSION = @'

version.lock:
	madlib install
	make -C madlib_modules/PartyBus/lib

.PHONY: clean
clean:
	rm -r $(BUILD_DIR)
