## Bandit Level 17

### Level Goal
> There are 2 files in the homedirectory: passwords.old and passwords.new. The password for the next level is in passwords.new and is the only line that has been changed between passwords.old and passwords.new

NOTE: if you have solved this level and see ‘Byebye!’ when trying to log into bandit18, this is related to the next level, bandit19

### What I Did
Login with sshkey from previous level:
```
ssh -i bandit17.key bandit17@bandit.labs.overthewire.org -p 2220
```

or using password
```
EReVavePLFHtFlFsjn3hyzMlvSuSAcRD
```

The password was stored in a file that differed from an older version.
```
bandit17@bandit:~$ ls
passwords.new  passwords.old
```

I compared both files using:
```
diff passwords.old passwords.new
```

The difference found was:
```
42c42
< 390zFj2NETFVZkqYw8UEFdN6h40oGVtT
/---
> x2gLTTjFwMOhQ8oWNbMN362QKxfRqGlO
```

### What I Learned
- How to compare files using `diff`
- How to identify modified content between file versions
- Basic file comparison techniques
