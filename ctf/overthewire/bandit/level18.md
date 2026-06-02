## Bandit Level 18

### Level Goal
> The password for the next level is stored in a file readme in the homedirectory. Unfortunately, someone has modified .bashrc to log you out when you log in with SSH.

### What I Did
The login shell was modified to immediately close interactive sessions.

Instead of opening a shell, I executed commands directly through SSH:
```
ssh bandit18@bandit.labs.overthewire.org -p 2220 ls
```

After discovering the readme file, I displayed its contents:
```
ssh bandit18@bandit.labs.overthewire.org -p 2220 cat readme
```

The password for the next level was displayed:
```
cGWpMaKXVwDUNgPAVJbWYuGHVn9zl3j8
```

### What I Learned
- How SSH can execute commands without opening an interactive shell
- How restricted shells can sometimes be bypassed through direct command execution
- How remote command execution is a built-in SSH feature