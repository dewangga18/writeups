## Bandit Level 13

### Level Goal
> The password for the next level is stored in /etc/bandit_pass/bandit14 and can only be read by user bandit14. For this level, you don’t get the next password, but you get a private SSH key that can be used to log into the next level. Look at the commands that logged you into previous bandit levels, and find out how to use the key for this level.
If you need help with this level: a hint file can be found in the home directory.
Make sure to read the error messages as they are informative.

### What I Did
Instead of a password, this level provided an SSH private key.

I viewed the key file and copied its contents into a local file:
```
cat sshkey.private // then copy
exit
nano bandit14.key // then paste 
```

After saving the key locally, I adjusted its permissions:
```
chmod 600 bandit14.key
```

### What I Learned
- How SSH key-based authentication works
- Why private keys require restrictive permissions
- How to use the `-i` option when connecting with SSH