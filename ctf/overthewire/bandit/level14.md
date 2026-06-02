## Bandit Level 14

### Level Goal
> The password for the next level can be retrieved by submitting the password of the current level to port 30000 on localhost.

### What I Did
I first retrieved the password stored on the system:
```
cat /etc/bandit_pass/bandit14
```

The current password:
```
MU4VWeTyJk8ROof1qqmcBPaLh7lDCPvS
```

Then I connected to the service running on port 30000 using Netcat and submitted the password:
```
nc localhost 30000
```

![Image](_assets/level14.png)

The password for the next level was displayed:
```
8xCjnmgoKbGLhHFAZlGE5Tmu4M2tKJQo
```

### What I Learned
- How to connect to services using Netcat
- Basic client-server communication through TCP