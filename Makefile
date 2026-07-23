ZILF ?= zilf
SOURCE := zork1.zil
OUTPUT := build/dork1.z3
ZIL_SOURCES := $(wildcard *.zil)

.PHONY: all verify clean

all: $(OUTPUT)

$(OUTPUT): $(ZIL_SOURCES) | build
	$(ZILF) build $(SOURCE) $(OUTPUT)

build:
	mkdir -p $@

verify: $(OUTPUT)
	./scripts/verify-story.sh $(OUTPUT)

clean:
	$(RM) $(OUTPUT)
	@rmdir build 2>/dev/null || true
