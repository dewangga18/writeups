## Bandit Level 11

### Level Goal
> The password for the next level is stored in the file data.txt, where all lowercase (a-z) and uppercase (A-Z) letters have been rotated by 13 positions

### What I Did
The content of data.txt was encoded using ROT13, where each letter is rotated by 13 positions.
To decode it, I used the `tr` command:
```
cat data.txt | tr 'A-Za-z' 'N-ZA-Mn-za-m'
```

The password for the next level was displayed:
```
7x16WNeHIi5YkIhWsfFIqoognUTyj9Q4
```

### What I Learned
- How ROT13 encoding works
- How to perform character substitution using `tr`
- Basic text transformation in Linux