SDK := macosx
BUILD_DIR := build
METAL := xcrun -sdk $(SDK) metal
METALLIB := xcrun -sdk $(SDK) metallib
AIR_FILE := $(BUILD_DIR)/PatternGallery.air
METALLIB_FILE := $(BUILD_DIR)/PatternGallery.metallib

.PHONY: all run clean

all: $(METALLIB_FILE)

$(BUILD_DIR):
	mkdir -p "$@"

$(AIR_FILE): PatternGallery.metal | $(BUILD_DIR)
	$(METAL) -fcikernel -c "$<" -o "$@"

$(METALLIB_FILE): $(AIR_FILE)
	$(METALLIB) --cikernel "$<" -o "$@"

run: $(METALLIB_FILE)
	cp "$(METALLIB_FILE)" "$(HOME)/Desktop/PatternGallery.metallib"
	osascript coreimage_metal_demo.applescript

clean:
	rm -f "$(AIR_FILE)" "$(METALLIB_FILE)"
	rm -f "$(HOME)/Desktop/PatternGallery.metallib"
