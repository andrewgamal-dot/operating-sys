CC = gcc
CFLAGS = -Wall -Wextra
TARGETS = fork output simple

all: $(TARGETS)

fork: process_creation.c
	$(CC) $(CFLAGS) -o $@ $<

output: linker1.c linker2.c
	$(CC) $(CFLAGS) -o $@ linker1.c linker2.c

simple: simple.c
	$(CC) $(CFLAGS) -o $@ $<

clean:
	rm -f $(TARGETS)

test: all
	@echo "=== Testing fork (process creation) ==="
	./fork
	@echo "=== Testing output (linker demo) ==="
	./output
	@echo "=== Testing simple (loader demo) ==="
	./simple

ldd-check: simple
	@echo "=== Checking dynamic libraries for simple ==="
	ldd simple

.PHONY: all clean test ldd-check
