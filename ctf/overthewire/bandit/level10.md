## Bandit Level 10

### Level Goal
> The password for the next level is stored in the file data.txt, which contains base64 encoded data

### What I Did
I decoded a base64 encoded file:
```
base64 -d data.txt
```
The password for the next level was displayed:
```
dtR173fZKb0RRsDFSGsg2RWnpNVj3qRr
```

### What I Learned
- How base64 encoding works
- How to decode base64 using `base64 -d`