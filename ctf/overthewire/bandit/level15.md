## Bandit Level 15

### Level Goal
> The password for the next level can be retrieved by submitting the password of the current level to port 30001 on localhost using SSL/TLS encryption.

### What I Did
```
bandit15@bandit:~$ nc localhost 30001
8xCjnmgoKbGLhHFAZlGE5Tmu4M2tKJQo // nothing happened
```
The service on port 30001 required SSL/TLS encryption.

Instead of Netcat, I connected using OpenSSL:
```
openssl s_client -connect localhost:30001 
```
After the TLS handshake completed, I submitted the previous password and received the next one.
```
Correct!
kSkvUpMQ7lBYyCM4GBPvCvT1BfWRy0Dx
```

### What I Learned
- Difference between plain TCP and SSL/TLS connections
- How to establish encrypted connections using OpenSSL
- Basic SSL/TLS handshake concepts