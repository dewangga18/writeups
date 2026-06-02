## Bandit Level 2

### Level Goal
> The password for the next level is stored in a file called --spaces in this filename-- located in the home directory

### What I Did
This file contains spaces in its name, so it must be properly handled by the shell.

I used several methods to access it:

1. Escaping spaces with backslashes
```
cat ./--spaces\ in\ this\ filename--
```

2. Quoting the filename
```
cat "./--spaces in this filename--"
```

3. Using tab completion

By typing part of the filename and pressing TAB, the shell automatically completed and escaped the filename correctly.
```
cat ./ -- TAB --
```

The password for the next level was displayed:

```
MNk8KNH3Usiio41PRUEoDFPqfxLPlSmx
```

### What I Learned
- How to handle filenames with spaces using escape characters (\)
- How to use quotes to safely handle complex filenames
- How tab completion helps avoid manual escaping errors
