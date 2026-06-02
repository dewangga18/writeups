## Bandit Level 8

### Level Goal
> The password for the next level is stored in the file data.txt and is the only line of text that occurs only once

### What I Did
I sorted the file to group duplicate lines:
```
sort data.txt
```

Then counted occurrences:
```
sort data.txt | uniq -c
```

Finally filtered unique lines:
```
sort data.txt | uniq -c | grep '^ *1 '
```

Alternative approach:
```
sort data.txt | uniq -u
```

The password for the next level was displayed:
```
4CKMh1JI91bUIZZPXDqGanal4xvAg0JM
```

### What I Learned
- How sort is required before `uniq`
- How to count duplicates using `uniq -c`
- How to extract unique lines using `uniq -u`