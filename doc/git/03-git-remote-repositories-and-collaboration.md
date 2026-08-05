# Git Remote Repositories and Collaboration

## Objective

Learn how Git works with remote repositories, push local code to GitHub, collaborate using Pull Requests, understand Fetch vs Pull, resolve Merge Conflicts, and contribute using Forks.

---

# What is a Remote Repository?

A remote repository is a Git repository hosted on a remote server that allows multiple developers to collaborate on the same project.

Popular Remote Repository Platforms

- GitHub
- GitLab
- Bitbucket
- Azure Repos
- AWS CodeCommit

---

# Why Remote Repository?

Without Remote Repository

Developer A
↓

Local Repository

Developer B

↓

Local Repository

No collaboration.

With Remote Repository

Developer A

↓

GitHub

↑

Developer B

↓

Both developers can collaborate using the same repository.

---

# Add Remote Repository

```bash
git remote add origin <repository-url>
```

Example

```bash
git remote add origin https://github.com/user/project.git
```

---

# View Remote Repository

```bash
git remote -v
```

Example

```
origin https://github.com/user/project.git (fetch)
origin https://github.com/user/project.git (push)
```

---

# Push Local Repository

Push code to GitHub

```bash
git push origin master
```

or

```bash
git push origin main
```

---

# Clone Repository

Download an existing repository.

```bash
git clone <repository-url>
```

Example

```bash
git clone https://github.com/user/project.git
```

Git automatically creates the project folder.

---

# Pull Request (PR)

## What is a Pull Request?

A Pull Request is a request to merge changes from one branch into another after code review.

It allows:

- Code Review
- Testing
- Discussion
- Approval
- Safe Merge

---

# Why Pull Request?

Wrong Approach

```
Developer

↓

Push directly to main
```

Anyone can break production.

Correct Approach

```
Feature Branch

↓

Push Branch

↓

Create Pull Request

↓

Code Review

↓

Approval

↓

Merge into Main
```

---

# Pull Request Workflow

Create Feature Branch

↓

Develop Feature

↓

Commit Changes

↓

Push Branch

```bash
git push origin feature/login
```

↓

Open GitHub

↓

Create Pull Request

↓

Reviewer Approves

↓

Merge into Main Branch

---

# Fetch

Download changes from remote repository.

```bash
git fetch origin main
```

Fetch downloads changes but **does not merge** them.

---

# Merge After Fetch

```bash
git merge origin/main
```

This updates your local branch after reviewing the fetched changes.

---

# Pull

```bash
git pull origin main
```

Equivalent to

```bash
git fetch origin main
git merge origin/main
```

Pull downloads and merges in one command.

---

# View All Branches

```bash
git branch -a
```

Shows:

- Local branches
- Remote branches

---

# Merge Conflict

## What is Merge Conflict?

A merge conflict occurs when two branches modify the same file and the same section of code.

Git cannot determine which version should be kept automatically.

Example

```
main

Line 10 = Hello

feature

Line 10 = Welcome
```

Git asks the developer to resolve the conflict.

---

# Resolve Merge Conflict

1. Open the conflicted file.
2. Remove conflict markers.
3. Keep the correct code.
4. Save the file.

Stage the resolved file.

```bash
git add filename
```

Commit the resolution.

```bash
git commit -m "Resolve merge conflict"
```

Conflict resolved successfully.

---

# Fork

## What is Fork?

A Fork creates your own copy of another person's repository under your GitHub account.

Useful when:

- You have Read access only.
- You want to contribute to an Open Source project.

---

# Fork Workflow

Original Repository

↓

Fork

↓

Repository copied to your GitHub account

↓

Clone Fork

↓

Create Branch

↓

Modify Code

↓

Commit Changes

↓

Push Changes

↓

Create Pull Request

↓

Project Owner Reviews

↓

Merge into Original Repository

---

# Difference Between Clone and Fork

| Clone | Fork |
|--------|------|
| Local copy | GitHub copy under your account |
| Used for repositories you can work on directly | Used when you don't have write permission |
| No new GitHub repository created | New GitHub repository created |

---

# Commands Learned

| Command | Description |
|----------|-------------|
| git remote add origin URL | Add remote repository |
| git remote -v | View remote URLs |
| git push origin main | Push changes |
| git clone URL | Clone repository |
| git fetch origin main | Download remote changes |
| git pull origin main | Fetch and merge |
| git branch -a | Show all local and remote branches |
| git add filename | Stage resolved conflict |
| git commit -m | Commit conflict resolution |

---

# Best Practices

- Never push directly to the main branch.
- Create a feature branch for every task.
- Open a Pull Request for review.
- Resolve conflicts carefully.
- Pull latest changes before starting work.
- Keep commits small and meaningful.
- Delete feature branches after merge.


---

# Summary

Today I learned:

- Remote Repository
- GitHub
- Add Remote
- Push
- Clone
- Pull Request
- Fetch
- Pull
- Merge Conflict
- Fork
- Collaboration Workflow

Next Topic:

Git Best Practices / Git Advanced Commands