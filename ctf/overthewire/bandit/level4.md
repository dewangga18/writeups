## Bandit Level 4

### Level Goal
> The password for the next level is stored in the only human-readable file in the inhere directory. Tip: if your terminal is messed up, try the “reset” command.

### What I Did
First, I entered the directory:
```
cd inhere
```

I checked the file types inside and combined it with grep:
```
file -- * | grep ASCII
```

I found a human-readable file (e.g. `-file07`). I read it using:
```
 cat ./-file07
```

The password for the next level was displayed:
```
4oQYVPkxZOOEOO5pTW81FB8j8lxXGUQw
```

### What I Learned
- How to identify file types using `file`
- How to filter command output using `grep`
- How to handle filenames starting with special characters `-`