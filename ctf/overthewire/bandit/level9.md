## Bandit Level 9

### Level Goal
> The password for the next level is stored in the file data.txt in one of the few human-readable strings, preceded by several ‘=’ characters.

### What I Did
I extracted readable strings from a binary file:
```
strings data.txt
```

Then filtered possible patterns:
```
strings data.txt | grep "="
```

The password for the next level was displayed:
```
FGUW5ilLVJrxX9kMYMmlN4MgbpfMiqey
```

### What I Learned
- How to extract readable text from binary files using `strings`
- How to combine `strings` with `grep` for filtering