# Compiling Assembly with `as` and `ld`

## Requirements

- Linux (x86-64)
- GNU Assembler (`as`)
- GNU Linker (`ld`)

### Install on Debian/Ubuntu:

```bash
sudo apt update
sudo apt install binutils
```

## Compile and Link
1. Assemble a source file into an object file
```bash
as file.s -o file.o
```

2. Link an executable
```bash
ld file.o -o file
```

3. Create a shared object
```bash
as shared_file.s -o shared_file.o
ld -shared shared_file.o -o shared_file.so
```

4. Linking a Shared Object dynamic link
```bash
ld ./shared_file.so file.o -dynamic-linker /lib64/ld-linux-x86-64.so.2 -o file
```
or static linking using object files
```bash
ld ./object_file.o file.o -o file
```

## Executing
```bash
./file
```
