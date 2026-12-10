#!/usr/bin/python3

print("\033[31mPython has started\033[0m")

try:
    while True:
        a = input()
        if not a:
            continue
        print("\033[31m" + a.upper() + "\033[0m", flush=True)
except EOFError:
    pass
