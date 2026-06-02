## Bandit Level 0 -> 1

### Level Goal 
> The password for the next level is stored in a file called readme located in the home directory. Use this password to log into bandit1 using SSH. Whenever you find a password for a level, use SSH (on port 2220) to log into that level and continue the game.

### What I Did
First, I listed all files in the current directory:
```
bandit0@bandit:~$ ls
```

I noticed a file named readme, so I read its contents using the cat command:
```
bandit0@bandit:~$ cat readme
```

This displayed the password for the next level:
```
ZjLjTmM6FvvyRnrb2rfNWOZOTa6ip5If
```

### What I Learned
- How to list files using `ls`
- How to read files using `cat`
- Basic Linux workflow for locating and extracting information from files
