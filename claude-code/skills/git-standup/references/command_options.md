# git-standup Command Options

Complete reference for git-standup command-line options.

## Basic Usage

```bash
git standup
```

Shows commits from the last working day for the current author.

## Core Options

### Author Filtering

**`-a <author>`**
- Filter commits by author name
- Use `"all"` to show commits from all contributors
- Examples:
  ```bash
  git standup -a "John Doe"
  git standup -a all
  ```

### Time Range

**`-d <days>`**
- Number of days back to include in the report
- Default: 1 (yesterday)
- Examples:
  ```bash
  git standup -d 7    # Last week
  git standup -d 14   # Last two weeks
  ```

**`-A <date>`**
- Show commits after this date
- Format: YYYY-MM-DD
- Example: `git standup -A 2026-01-15`

**`-B <date>`**
- Show commits before this date
- Format: YYYY-MM-DD
- Example: `git standup -B 2026-01-20`

**`-w <weekday-range>`**
- Set custom weekday range for "last working day" calculation
- Format: DAY-DAY (e.g., MON-FRI, SUN-THU)
- Examples:
  ```bash
  git standup -w SUN-THU    # For regions with Sun-Thu work weeks
  git standup -w MON-FRI    # Standard work week (default)
  ```

### Repository Scanning

**`-m <depth>`**
- Control directory recursion depth when scanning for repositories
- Limits how deep git-standup searches for nested repositories
- Example: `git standup -m 2`

**`-b <branch>`**
- Restrict output to specific branch
- Example: `git standup -b main`

### Output Options

**`-D <date-format>`**
- Customize date format in output
- Uses standard date format strings
- Example: `git standup -D relative`

**`-c`**
- Show diff-stat for each commit
- Displays files changed and line additions/deletions
- Example: `git standup -c`

**`-g`**
- Display GPG signature status for commits
- Shows whether commits are signed and verified
- Example: `git standup -g`

**`-r`**
- Generate report file instead of displaying to terminal
- Creates a file with the standup report
- Example: `git standup -r`

### Fetch Options

**`-f`**
- Fetch latest commits from remote before displaying
- Ensures report includes the most recent commits
- Example: `git standup -f`

## Common Usage Patterns

### Personal Daily Standup
```bash
git standup -d 1
```

### Team Weekly Summary
```bash
git standup -a all -d 7 -c
```

### Sprint Review Preparation
```bash
git standup -d 14 -c -r
```

### Check Specific Date Range
```bash
git standup -A 2026-01-15 -B 2026-01-20
```

### Multi-Repository Workspace
```bash
# Run from parent directory containing multiple repos
git standup -m 3 -d 5
```

## Installation Check

Verify git-standup is installed:
```bash
which git-standup
git standup --help
```

If not installed, recommend installation via:
- **npm**: `npm install -g git-standup`
- **Homebrew**: `brew install git-standup`
