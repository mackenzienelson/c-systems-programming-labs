# Builds the stats program from two translation units. Each object file
# depends on stats.h, so changing the header rebuilds both.

CC = gcc
CFLAGS = -Wall -Wextra -g

stats: main.o stats.o
	$(CC) $(CFLAGS) -o stats main.o stats.o

main.o: main.c stats.h
	$(CC) $(CFLAGS) -c main.c

stats.o: stats.c stats.h
	$(CC) $(CFLAGS) -c stats.c

clean:
	rm -f *.o stats

.PHONY: clean
