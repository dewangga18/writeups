## Bandit Level 6

### Level Goal
> The password for the next level is stored somewhere on the server and has all of the following properties: owned by user bandit7, owned by group bandit6, 33 bytes in size

### What I Did
I searched the entire system starting from root:
```
find / -user bandit7 -group bandit6 -size 33c 2>/dev/null
```

After locating the file, I read its contents:
```
cat /var/lib/dpkg/info/bandit7.password
```

The password for the next level was displayed:
```
morbNTDkSW6jIlUc0ymOdMaLnOlFVAaj
```

### What I Learned
- How to use `find` with multiple filters (user, group, size)
- How file permissions and ownership work in Linux
- How to suppress errors using `2>/dev/null`