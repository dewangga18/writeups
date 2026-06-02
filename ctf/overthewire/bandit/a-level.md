## Bandit Level 0 

### Level Goal
> The goal of this level is for you to log into the game using SSH. The host to which you need to connect is bandit.labs.overthewire.org, on port 2220. The username is bandit0 and the password is bandit0. Once logged in, go to the Level 1 page to find out how to beat Level 1.

### What I Did
This is the first step to join the Bandit game using an SSH server.

Since the credentials were provided, I directly logged in using:
```
ssh bandit0@bandit.labs.overthewire.org -p 2220
```

When prompted, I entered the password:
```
bandit0
```

### What I Learned
- Basic usage of SSH for remote server access
- How to specify a custom port using `-p`
- Structure of SSH connection: `ssh user@host -p port`
