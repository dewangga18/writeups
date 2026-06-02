## Bandit Level 1

### Level Goal
> The password for the next level is stored in a file called - located in the home directory

### What I Did
A file named `-` is treated as a special character by Linux commands, often interpreted as a stdin option. To read this file, I used:
```
cat ./-
```

This forces the system to treat - as a file path instead of an option.

The password for the next level was displayed:
```
263JGJPfgU6LtdEvgfWU1XP5yac29mFx
```

### What I Learned
- How to handle filenames starting with special characters like `-`
- How `./` forces Linux to treat input as a file path instead of a command option
- Basic Linux file handling edge cases