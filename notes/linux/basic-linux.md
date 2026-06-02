# Basic Linux Notes



## SSH

| Command | Description |
|---|---|
| `ssh user@host -p port` | Connect to a remote server via SSH with a custom port |

**Example:**
```bash
ssh bandit0@bandit.labs.overthewire.org -p 2220
```

---

## File & Directory Navigation

| Command | Description |
|---|---|
| `ls` | List files in current directory |
| `ls -a` | List all files including hidden ones (prefixed with `.`) |
| `ls -la` | Long listing with hidden files |
| `cd <dir>` | Change directory |
| `cat <file>` | Read and print file content |

**Hidden files** in Linux start with `.` and are invisible with plain `ls`.

---

## Handling Special Filenames

| Scenario | Solution |
|---|---|
| Filename starts with `-` | Use `./` prefix → `cat ./-` |
| Filename has spaces | Escape with `\` → `cat ./file\ name` or use quotes → `cat "./file name"` |
| Unknown long filename | Use **Tab completion** to auto-complete |

---

## Finding Files

| Command | Description |
|---|---|
| `file -- *` | Show file types of all files |
| `file -- * \| grep ASCII` | Filter only human-readable (ASCII) files |
| `find <path> -type f -size <N>c` | Find files by size (`c` = bytes) |
| `find / -user <u> -group <g> -size <N>c 2>/dev/null` | Find by owner, group, and size; suppress errors |

**Example:**
```bash
# Find file by size
find maybehere* -type f -size 1033c

# Find across whole system by owner/group
find / -user bandit7 -group bandit6 -size 33c 2>/dev/null
```

> `2>/dev/null` redirects error messages (permission denied, etc.) to suppress them.

---

## Searching Inside Files

| Command | Description |
|---|---|
| `grep "<pattern>" <file>` | Search for a pattern inside a file |
| `strings <file>` | Extract human-readable strings from binary files |
| `strings <file> \| grep "="` | Filter readable strings by pattern |

**Example:**
```bash
grep "millionth" data.txt
strings data.txt | grep "="
```

---

## Sorting & Deduplication

| Command | Description |
|---|---|
| `sort <file>` | Sort lines alphabetically |
| `uniq -c` | Count duplicate lines (must sort first) |
| `uniq -u` | Show only lines that appear **once** |

**Example:**
```bash
# Find the only unique line in a file
sort data.txt | uniq -u
```

> `uniq` only works correctly on **sorted** input.

---

## Encoding / Decoding

| Command | Description |
|---|---|
| `base64 -d <file>` | Decode a base64-encoded file |

**Example:**
```bash
base64 -d data.txt
```

---

## Loops & Scripting Basics

```bash
# Loop through directories and list contents
for d in maybehere*; do ls -la "$d"/*; done
```

---

## Quick Reference — Commands by Level

| Level | Key Command(s) | Concept |
|---|---|---|
| 0 | `ls`, `cat` | Basic file reading |
| 1 | `cat ./-` | Special char filename (`-`) |
| 2 | `cat "./name with spaces"` | Filename with spaces |
| 3 | `ls -a` | Hidden files |
| 4 | `file -- * \| grep ASCII` | File type detection |
| 5 | `find -type f -size 1033c` | Find by size |
| 6 | `find / -user … -group … 2>/dev/null` | Find by owner/group |
| 7 | `grep "millionth" data.txt` | Search in file |
| 8 | `sort \| uniq -u` | Find unique line |
| 9 | `strings \| grep "="` | Strings in binary |
| 10 | `base64 -d` | Base64 decode |
