# Git Introduction

## Objective

Learn the fundamentals of Git, install Git, configure the user, create a local repository, and perform the first commit.

---

# What is Git?

Git is a distributed Version Control System (VCS) used to track changes in source code and collaborate with developers.

It allows developers to:

- Track code history
- Restore previous versions
- Work in teams
- Create branches
- Merge code
- Maintain project history

---

# Why Git?

Without Git

Developer edits files
↓
Old code is lost
↓
No history

With Git

Developer
↓
Commit Changes
↓
Git Repository
↓
Complete History

---

# Features

- Distributed Version Control
- Fast and Lightweight
- Branching
- Merging
- Version History
- Easy Collaboration
- Open Source

---

# Install Git

Ubuntu

```bash
sudo apt update
sudo apt install git -y
```

Verify Installation

```bash
git --version
```

Example

```
git version 2.43.0
```

---

# Configure Git

Set Username

```bash
git config --global user.name "Rohit Satelkar"
```

Set Email

```bash
git config --global user.email "your-email@example.com"
```

Verify Configuration

```bash
git config --list
```

---

# Create a Git Repository

```bash
mkdir git-lab
cd git-lab
git init
```

Output

```
Initialized empty Git repository
```

---

# Repository Structure

```
Working Directory
        │
git add
        │
Staging Area
        │
git commit
        │
Local Repository
```

---

# First Commit Workflow

Create File

```bash
touch index.html
```

Check Status

```bash
git status
```

Add File

```bash
git add index.html
```

Commit

```bash
git commit -m "Initial Commit"
```

---

# View Repository Status

```bash
git status
```

Example Output

```
nothing to commit
working tree clean
```

---

# View Commit History

Complete Log

```bash
git log
```

One Line Log

```bash
git log --oneline
```

Commit with Changed Files

```bash
git log --name-only
```

---

# Commands Learned

| Command | Purpose |
|----------|----------|
| git init | Initialize Repository |
| git status | Show Repository Status |
| git add | Add Files to Staging Area |
| git commit | Save Changes |
| git log | Show Commit History |
| git log --oneline | Compact Commit History |
| git log --name-only | Show Changed Files |
| git config user.name | Configure Username |
| git config user.email | Configure Email |

---

# Git Workflow

Create File

↓

git status

↓

git add

↓

git commit

↓

git log

---

# Real World Use Case

A developer creates a new feature.

- Creates source code
- Adds files
- Commits changes
- Pushes to GitHub
- Opens Pull Request
- Team Reviews
- Merge into Main Branch

---

# Common Mistakes

❌ Forgetting to configure username

❌ Forgetting git add

❌ Wrong commit message

❌ Editing files after commit without recommitting



---

# Summary

Today I learned

- Git Introduction
- Git Installation
- Git Configuration
- Git Repository Creation
- First Commit
- Repository Status
- Commit History Commands

Next Topic

Git Branching