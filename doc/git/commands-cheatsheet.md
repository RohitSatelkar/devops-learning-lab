## Git Command Cheat Sheet

# Installation

```bash
git --version
git config --list
```

---

# Configure User

```bash
git config --global user.name "Your Name"

git config --global user.email "your@email.com"
```

---

# Initialize Repository

```bash
git init
```

---

# Repository Status

```bash
git status
```

---

# Add Files

Single File

```bash
git add file.txt
```

All Files

```bash
git add .
```

---

# Commit

```bash
git commit -m "Initial Commit"
```

---

# Commit History

Complete History

```bash
git log
```

One Line

```bash
git log --oneline
```

Files Changed

```bash
git log --name-only
```

---

# Helpful Commands

Show Configuration

```bash
git config --list
```

Show Username

```bash
git config user.name
```

Show Email

```bash
git config user.email
```

---

# Commands Covered

| Command | Description |
|----------|-------------|
| git init | Initialize Repository |
| git status | Repository Status |
| git add | Stage Changes |
| git commit | Save Changes |
| git log | Commit History |
| git log --oneline | One-line History |
| git log --name-only | Changed Files |
| git config | Configure Git |

---

# Quick Revision

```
git init

git status

git add .

git commit -m "message"

git log

git log --oneline

git log --name-only
```