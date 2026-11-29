# C Systems Programming Labs

A set of six short C programs that explore how a program looks from the operating system's side: memory layout, separate compilation, debugging with gdb, finding memory errors with Valgrind, and what `fork` and `exec` do to a process's address space. All programs build without warnings under `-Wall -Wextra`, and the fixed versions run clean under Valgrind.

## Labs

| Directory | Topic | What it shows |
|---|---|---|
| `pointer/` | Pointers and memory | Pointer arithmetic, double pointers, and which variables live on the stack vs. the heap |
| `build/` | Separate compilation | A Makefile with correct header dependencies, so changing `stats.h` rebuilds every file that includes it |
| `debug/` | Debugging with gdb | An off-by-one loop that read past the end of a heap array. The output happened to look correct, so the bug only showed up when stepping through in gdb. |
| `address-space/` | Virtual memory and `/proc` | Recursion that prints stack and heap addresses at each depth, then pauses so you can compare them against `/proc/<pid>/maps`. The stack grows down and the heap grows up. |
| `memory-bugs/` | Finding bugs with Valgrind | Four memory errors (heap overflow, uninitialized read, use-after-free, memory leak), each found with Valgrind and fixed |
| `processes/` | `fork` and `exec` | A parent forks a child that changes a global, a stack variable, and a heap value. The parent's copies stay the same, which shows copy-on-write. The child then `exec`s a new program, which replaces its whole address space. |

## Building and Running

```bash
make                # builds every lab
make clean

# Examples
./memory-bugs/memory-bugs 3                      # run one memory-bug test
valgrind --leak-check=full ./memory-bugs/memory-bugs 3

cd processes && ./parent                         # must run from this directory so it can exec ./child
```

`address-space` and `processes` pause and wait for Enter so you can inspect the running process. While one is paused, in another terminal:

```bash
cat /proc/<pid>/maps     # every mapped region: stack, heap, code, libraries
```

These labs need Linux, since they rely on `/proc`, `fork`, and `exec`.

## Acknowledgments

Completed for CMPSC 473 (Operating Systems) at Penn State, Fall 2026. The base programs were provided by the course. My work was the Makefile, the bug fixes, the heap-array code in `pointer.c`, and the investigation with gdb, Valgrind, and `/proc`.
