# find-duplicates

## The problem
Duplicate files are silently eating your disk space, and finding them by hand is impossible.

## What it does
Finds files with identical content (compared by MD5 hash) under a directory and prints them grouped together, with how many copies of each file exist. It only lists them — it never deletes anything.

## Requirements
- Linux / macOS
- `find`, `md5sum`, `sort`, `awk` (pre-installed)

## Usage
```bash
chmod +x find-dups.sh
./find-dups.sh [directory]
```

## Example
```bash
./find-dups.sh ~/Pictures
```

## Example output
```
Found 1 groups of duplicate files:

--- 2 copies (md5 408f11226ef99abb6d883af0d44bb2dd) ---
  /home/user/Pictures/a.txt
  /home/user/Pictures/c.txt
```

## License
MIT
