# Basic Linux Notes

> Summarized from OverTheWire Bandit CTF writeups (Level 0–19)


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
| `cat file \| tr 'A-Za-z' 'N-ZA-Mn-za-m'` | Decode ROT13 encoded text |

**Example:**
```bash
base64 -d data.txt
cat data.txt | tr 'A-Za-z' 'N-ZA-Mn-za-m'
```

> ROT13 rotates each letter by 13 positions. Applying it twice returns the original text.

---

## Hex Dumps & Compression

| Command | Description |
|---|---|
| `xxd -r <file> > out` | Reverse a hex dump back to binary |
| `file <file>` | Detect actual file type from magic bytes |
| `gzip -d <file>.gz` | Decompress a gzip archive |
| `bzip2 -d <file>.bz2` | Decompress a bzip2 archive |
| `tar xf <file>.tar` | Extract a tar archive |
| `mktemp -d` | Create a safe temporary working directory |

**Workflow:**
```bash
mktemp -d           # create temp dir
cp data.txt /tmp/mydir/
xxd -r data.txt > data.bin
file data.bin       # check type, then decompress accordingly
gzip -d data.bin.gz
```

> Always check the file type after each extraction step — the archive may be nested multiple times.

---

## SSH Keys & Permissions

| Command | Description |
|---|---|
| `ssh -i <keyfile> user@host -p port` | Connect using a private SSH key |
| `chmod 600 <keyfile>` | Set correct permissions for SSH private key |
| `ssh user@host -p port <command>` | Run a command on remote without opening a shell |

**Example:**
```bash
# Use key to login
ssh -i bandit14.key bandit14@bandit.labs.overthewire.org -p 2220

# Execute remote command directly
ssh bandit18@bandit.labs.overthewire.org -p 2220 cat readme
```

> SSH private keys **must** have `chmod 600` or SSH will refuse to use them.

---

## Networking Tools

| Command | Description |
|---|---|
| `nc <host> <port>` | Connect to a TCP service (Netcat) |
| `openssl s_client -connect host:port` | Connect to an SSL/TLS service |
| `openssl s_client -quiet -connect host:port` | Connect without SSL noise |
| `openssl s_client -ign_eof -connect host:port` | Don't close on EOF |
| `nmap -T4 -p <range> <host>` | Scan for open ports in a range |

**Example:**
```bash
# Plain TCP
nc localhost 30000

# SSL/TLS encrypted
openssl s_client -connect localhost:30001

# Port scan
nmap -T4 -p 31000-32000 localhost
```

> Use `openssl s_client` instead of `nc` when the service requires SSL/TLS.

---

## File Comparison

| Command | Description |
|---|---|
| `diff <file1> <file2>` | Show differences between two files |

**Example:**
```bash
diff passwords.old passwords.new
```

> Output: `<` = old line, `>` = new line.

---

## SUID Binaries & Privilege

| Concept | Description |
|---|---|
| SUID binary | Executes with the **owner's** permissions, not the caller's |
| `ls -la` | Check for `s` in permissions (e.g. `-rwsr-xr-x`) |

**Example:**
```bash
# Run SUID binary to read a file as another user
./bandit20-do cat /etc/bandit_pass/bandit20
```

> SUID programs are a common privilege escalation vector — the process runs as the file's owner, not the caller.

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
| 11 | `tr 'A-Za-z' 'N-ZA-Mn-za-m'` | ROT13 decode |
| 12 | `xxd -r`, `gzip -d`, `bzip2 -d`, `tar xf` | Hex dump + nested compression |
| 13 | `ssh -i key`, `chmod 600` | SSH key authentication |
| 14 | `nc localhost 30000` | Netcat TCP communication |
| 15 | `openssl s_client -connect` | SSL/TLS connection |
| 16 | `nmap -p 31000-32000` + `openssl` | Port scan + SSL |
| 17 | `diff passwords.old passwords.new` | File comparison |
| 18 | `ssh host -p port <command>` | Remote command via SSH |
| 19 | `./bandit20-do cat /etc/bandit_pass/…` | SUID binary privilege |
