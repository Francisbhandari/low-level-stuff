#!/usr/bin/python3

try:
    while True:
        a=input()
        if not a:
            continue
        if a.lower()=="exit":
            break
        print(a.upper(), flush=True)
except EOFError:
    pass
