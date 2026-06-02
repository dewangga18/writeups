## Bandit Level 3

### Level Goal
> The password for the next level is stored in a hidden file in the inhere directory.

### What I Did
First, I listed all files in the current directory:
```
ls
```

I found a directory named `inhere`, so I moved into it using:
```
cd inhere
```

Inside the directory, `ls` command returned no visible files. This suggested that the file might be hidden, so I used the `-a` option:
```
ls -a
```

A hidden file named `...Hiding-From-You` appeared. I read its contents using:
```
cat ...Hiding-From-You
```

The password for the next level was displayed:
```
2WmrDFRmJIq3IPxneAaMGhap0pFhF3NJ
```

### What I Learned
- How to list all files using `ls -a`
- How to read files using `cat`
- How hidden files are commonly used in Linux to obscure data