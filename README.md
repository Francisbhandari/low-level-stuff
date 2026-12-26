# Low-Level Stuff

This repository contains Linux low-level programming experiments written in C and
x86-64 assembly. The examples explore process and memory management concepts
such as argument and environment handling, `fork`/`execve`, pipes, program
startup, basic string and number routines, and a small socket-based web server.

The code is intended for learning and experimentation on Linux. The assembly
examples use GNU `as`/`ld` with Intel syntax, and the C examples can be compiled
with GCC.

## Directory Overview

- [`asm/`](asm/) — x86-64 assembly programs, functions, and utilities.
- [`c/`](c/) — C programs demonstrating processes, program execution,
  arguments, environment variables, pipes, and Python/C pipe integration.

See [`asm/README.md`](asm/README.md) for assembly build instructions and
[`c/README.md`](c/README.md) for C build instructions.

## File Index

### Assembly

| File | Purpose |
| --- | --- |
| [`asm/atoi.s`](asm/atoi.s) | Converts a signed integer string to an integer, with `atoi_digit` support. |
| [`asm/atoi_2_digits.s`](asm/atoi_2_digits.s) | Converts a two-character digit string to an integer. |
| [`asm/atoi_digit.s`](asm/atoi_digit.s) | Converts one ASCII digit character to an integer. |
| [`asm/calculator.s`](asm/calculator.s) | Command-line calculator supporting unary and binary operations. |
| [`asm/char_lower.s`](asm/char_lower.s) | Converts an uppercase character to lowercase. |
| [`asm/count_distinct_bytes.s`](asm/count_distinct_bytes.s) | Counts distinct byte values in an input byte array. |
| [`asm/itoa.s`](asm/itoa.s) | Converts an integer to a string in an output buffer. |
| [`asm/printf.s`](asm/printf.s) | Minimal command-line formatted output/string-printing experiment. |
| [`asm/second_byte.s`](asm/second_byte.s) | Extracts the second byte of an input value. |
| [`asm/shift_left.s`](asm/shift_left.s) | Shifts an input value left by four bits. |
| [`asm/str_swapcase.s`](asm/str_swapcase.s) | Swaps the case of characters in a string in place. |
| [`asm/str_upper.s`](asm/str_upper.s) | Converts a string to uppercase in place. |
| [`asm/summing_argv.s`](asm/summing_argv.s) | Reads numeric command-line arguments and prints their sum. |
| [`asm/unsigned_atoi.s`](asm/unsigned_atoi.s) | Converts an unsigned numeric string to an integer. |
| [`asm/web_server.s`](asm/web_server.s) | Small x86-64 Linux socket server experiment. |
| [`asm/README.md`](asm/README.md) | Assembly requirements and `as`/`ld` build instructions. |

### C

| File | Purpose |
| --- | --- |
| [`c/argv.c`](c/argv.c) | Prints the argument count and command-line arguments. |
| [`c/envp.c`](c/envp.c) | Prints the process environment variables passed through `envp`. |
| [`c/fork.c`](c/fork.c) | Demonstrates parent and child execution after `fork`. |
| [`c/fork_execve.c`](c/fork_execve.c) | Demonstrates forking and running `print_hello` with `execve` in the child. |
| [`c/pipe.c`](c/pipe.c) | Demonstrates a pipe and communication from parent to child. |
| [`c/print_hello.c`](c/print_hello.c) | Small program that prints `Hello`; used by the `execve` examples. |
| [`c/waitpid.c`](c/waitpid.c) | Runs `print_hello` in a child and waits for it with `waitpid`. |
| [`c/README.md`](c/README.md) | C requirements and GCC build instructions. |

### C Pipe Subdirectory

| File | Purpose |
| --- | --- |
| [`c/pipes/pipe_execve.c`](c/pipes/pipe_execve.c) | Creates a pipe, forks, redirects child input, and executes a Python uppercase converter. |
| [`c/pipes/pipe_execve_pipe.c`](c/pipes/pipe_execve_pipe.c) | Uses two pipes for parent/child communication, upper-case conversion, and a parent-side Caesar cipher. |
| [`c/pipes/print_ucase.py`](c/pipes/print_ucase.py) | Python line converter used as the child process in `pipe_execve.c`. |
| [`c/pipes/ucase.py`](c/pipes/ucase.py) | Python upper-case line converter used as the child process in `pipe_execve_pipe.c`. |

### Repository Configuration

| File | Purpose |
| --- | --- |
| [`README.md`](README.md) | Repository overview and index of files and experiments. |
| [`.gitignore`](.gitignore) | Ignores the `bin` output directories under `asm/` and `c/`. |
