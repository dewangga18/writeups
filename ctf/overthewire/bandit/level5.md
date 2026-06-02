## Bandit Level 5

### Level Goal
> The password for the next level is stored in a file somewhere under the inhere directory and has all of the following properties:

### What I Did
I searched through multiple directories inside inhere:
```
cd inhere
```

I first tried looping through directories:
```
for d in maybehere*; do ls -la "$d"/*; done
```

Then I used a more efficient approach with find:
```
find maybehere* -type f -size 1033c
```

After finding the correct file, I read it:
```
cat maybehere07/.file2
```

The password for the next level was displayed:
```
HWasnPhtq9AVKe0dmk45nxy20cvUa6EG
```

### What I Learned
- How to loop through directories using `for`
- How to search files using `find`
- How to filter files by size using `-size 1033c`
- How to combine multiple commands for efficient searching