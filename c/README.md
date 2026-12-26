# Compiling C with `gcc`

## Requirements

- Linux (x86-64)
- GNU C Compiler (`gcc`)
- GNU C Library and development tools

### Install on Debian/Ubuntu:

```bash
sudo apt update
sudo apt install build-essential
```

## Compile and Link

Compile a source file into an executable:

```bash
gcc file.c -o file
```

## Executing

```bash
./file
```

## Repository Examples

Run the C programs from the directory containing their compiled executables and supporting files.

For example, `fork_execve.c` and `waitpid.c` execute `./print_hello`, so compile both programs in `c/` and run them from that directory:

```bash
gcc print_hello.c -o print_hello
gcc fork_execve.c -o fork_execve
./fork_execve
```

The programs in `pipes/` expect their Python helper scripts and compiled executables to be available in `pipes/`, where the scripts are run. Compile and run them from that directory.
