CFLAGS = -std=c99 -Wall -Wextra -Wpedantic
OUT_DIR = build
EXE = $(OUT_DIR)/game

.PHONY: all run clean

all: $(EXE)

$(EXE): main.c
	mkdir -p $(@D)
	$(CC) $(CFLAGS) $(filter %.c,$^) -o $@

run: $(EXE)
	@./$(EXE) $(ARGS)

clean:
	rm -r $(OUT_DIR)
