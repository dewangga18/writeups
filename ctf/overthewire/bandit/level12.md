## Bandit Level 12

### Level Goal
> The password for the next level is stored in the file data.txt, which is a hexdump of a file that has been repeatedly compressed. For this level it may be useful to create a directory under /tmp in which you can work. Use mkdir with a hard to guess directory name. Or better, use the command “mktemp -d”. Then copy the datafile using cp, and rename it using mv (read the manpages!)

### What I Did
The file was provided as a hexadecimal dump and had been compressed multiple times using different formats.
First, I created a working directory inside /tmp and copied the file there:

```
mkdir /tmp/<folder>
cp ~/data.txt /tmp/<folder>
```

I converted the hex dump back into binary format:
```
cd /tmp/<folder>
xxd -r data.txt > data.bin
```

After each extraction step, I checked the file type:
```
file data.bin
```

Depending on the detected format, I extracted it using the appropriate tool:
```
gzip -d <file-name>.gz
bzip2 -d <file-name>.bz2
tar xf <file-name>.tar
```

![Image](_assets/level12.png)


The password for the next level was displayed:
```
FO5dwFsc0cbaIiH0h8J2eUks2vdTDwAn
```

### What I Learned
- How to reverse a hex dump using xxd -r
- How to identify file formats using file
- How to work with gzip, bzip2, and tar archives
- The importance of verifying file types before extraction