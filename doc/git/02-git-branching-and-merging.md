# Git Branching and Merging

## Objective

Learn how to create branches, switch between branches, merge branches, and understand Fast Forward and No Fast Forward merge strategies.

---

# What is a Branch?

A branch is an independent line of development.

It allows developers to work on new features or bug fixes without affecting the main codebase.

Example:

```
main
 │
 ├── feature/login
 │
 ├── feature/payment
 │
 └── bugfix/header
```

Each developer can work on their own branch independently.

---

# Why Do We Use Branches?

Without branches:

Developer A edits the same code as Developer B.

↓

Conflicts occur.

↓

Production becomes unstable.

With branches:

Developer A works on Login Feature.

Developer B works on Payment Feature.

Developer C fixes Bugs.

↓

All changes are merged only after testing.

---

# Create a New Branch

Create and switch to a new branch

```bash
git checkout -b feature/login
```

Example

```bash
git checkout -b feature/signout
```

Output

```
Switched to a new branch 'feature/signout'
```

---

# Create Branch Without Switching

```bash
git branch feature/payment
```

---

# List All Branches

```bash
git branch
```

Example

```
* main
  feature/login
  feature/payment
```

The `*` indicates the current branch.

---

# Switch Branch

```bash
git checkout main
```

or

```bash
git checkout feature/login
```

---

# Delete Branch

```bash
git branch -d feature/login
```

Git deletes the branch only if it has already been merged.

---

# View Branch History

To determine where a branch was created from:

```bash
git checkout feature/signout
```

Then run:

```bash
git log --graph --decorate
```

This displays:

- Commit history
- Branch pointers
- Merge commits
- Branch relationships

Example

```
* commit1 (HEAD -> feature/signout)
|
* commit2
|
* commit3 (main)
```

---

# Merge Branch

Switch to the target branch first.

Example:

```bash
git checkout main
```

Merge another branch.

```bash
git merge feature/signout
```

Git combines the changes from the feature branch into the current branch.

---

# Types of Merge

## 1. Fast Forward Merge

A Fast Forward merge occurs when the target branch has not changed since the feature branch was created.

Example

```
Before Merge

main

A ----- B

          \
           C ----- D

feature
```

After Merge

```
A ----- B ----- C ----- D

main
feature
```

Git simply moves the `main` branch pointer forward.

### Characteristics

- No merge commit
- Clean history
- Faster
- Used when there are no parallel commits

Command

```bash
git merge feature/signout
```

Git performs a Fast Forward merge automatically when possible.

---

## 2. No Fast Forward Merge

A No Fast Forward merge occurs when both branches have new commits.

Example

```
Before Merge

          C ----- D

         /

A ----- B

         \

          E ----- F
```

After Merge

```
          C ----- D

         /         \

A ----- B --------- M

         \         /

          E ----- F
```

`M` is the merge commit.

### Characteristics

- Creates a separate merge commit
- Preserves branch history
- Easier to understand feature development
- Commonly used in enterprise projects

Command

```bash
git merge --no-ff feature/signout
```

---

# Fast Forward vs No Fast Forward

| Feature | Fast Forward | No Fast Forward |
|---------|--------------|-----------------|
| Merge Commit | No | Yes |
| History | Linear | Preserves branch history |
| Branch Record | Lost | Preserved |
| Best For | Small personal changes | Team collaboration |

---

# Real World Workflow

Developer creates a feature branch.

↓

Writes code.

↓

Commits changes.

↓

Tests the feature.

↓

Switches to main.

↓

Merges feature branch.

↓

Deletes feature branch.


---

# Common Mistakes

❌ Forgetting to switch to the target branch before merging

❌ Deleting a branch before merging

❌ Working directly on the main branch

❌ Not checking branch history before merging

---

# Best Practices

- Create a separate branch for every feature.
- Keep branch names meaningful (e.g., `feature/login`, `bugfix/payment`).
- Commit frequently with clear messages.
- Merge only after testing.
- Delete feature branches after a successful merge.

---


# Summary

Today I learned:

- Git Branches
- Creating branches
- Switching branches
- Listing branches
- Deleting branches
- Viewing commit graph
- Branch merging
- Fast Forward Merge
- No Fast Forward Merge

Next Topic:

Git Remote Repository (GitHub)