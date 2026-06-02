## Bandit Level 19

### Level Goal
> To gain access to the next level, you should use the setuid binary in the homedirectory. Execute it without arguments to find out how to use it. The password for this level can be found in the usual place (/etc/bandit_pass), after you have used the setuid binary.

### What I Did
The directory contained a binary named bandit20-do.
```
ssh -p 2220 bandit19@bandit.labs.overthewire.org ls
```

I inspected its purpose and found that it was a SUID binary that executes commands with the permissions of another user.

I used it to read the password file:
```
ssh -p 2220 bandit19@bandit.labs.overthewire.org ./bandit20-do cat /etc/bandit_pass/bandit20
```

The password for the next level was displayed:
```
0qXahG8ZjOVMN9Ghs7iOWsCfZyXOUbYO
```

### What I Learned
- How SUID binaries work in Linux
- How privilege escalation can occur through SUID programs
- Why file access depends on the permissions of the executing process, not only the current user
