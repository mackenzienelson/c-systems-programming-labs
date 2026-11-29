# Builds every lab. Run `make` in a subdirectory to build just one.
DIRS = pointer build debug address-space memory-bugs processes

all:
	@for d in $(DIRS); do $(MAKE) -C $$d || exit 1; done

clean:
	@for d in $(DIRS); do $(MAKE) -C $$d clean; done

.PHONY: all clean
