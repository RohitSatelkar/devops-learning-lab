# Git Command Cheat Sheet

## Git Installation

Check Git Version

```bash
git --version
```

Install Git (Ubuntu)

```bash
sudo apt update
sudo apt install git -y
```

---

# Git Configuration

Configure Username

```bash
git config --global user.name "Your Name"
```

Configure Email

```bash
git config --global user.email "your-email@example.com"
```

View Configuration

```bash
git config --list
```

View Username

```bash
git config user.name
```

View Email

```bash
git config user.email
```

---

# Repository Commands

Initialize Repository

```bash
git init
```

Check Repository Status

```bash
git status
```

---

# Staging and Commit

Add Single File

```bash
git add file.txt
```

Add All Files

```bash
git add .
```

Commit Changes

```bash
git commit -m "Commit Message"
```

---

# Commit History

Complete History

```bash
git log
```

One Line History

```bash
git log --oneline
```

Show Changed Files

```bash
git log --name-only
```

Show Branch Graph

```bash
git log --graph --decorate
```

---

# Branch Commands

Create New Branch

```bash
git branch feature/login
```

Create and Switch Branch

```bash
git checkout -b feature/login
```

List Branches

```bash
git branch
```

Switch Branch

```bash
git checkout main
```

Delete Merged Branch

```bash
git branch -d feature/login
```

Delete Branch Forcefully

```bash
git branch -D feature/login
```

---

# Merge Commands

Merge Branch

```bash
git merge feature/login
```

No Fast Forward Merge

```bash
git merge --no-ff feature/login
```

Abort Merge

```bash
git merge --abort
```

---


# Remote Repository

Add Remote Repository

```bash
git remote add origin <repository-url>
```

View Remote Repository

```bash
git remote -v
```

Clone Repository

```bash
git clone <repository-url>
```

Push Changes

```bash
git push origin main
```

Push Feature Branch

```bash
git push origin feature/login
```

Fetch Changes

```bash
git fetch origin main
```

Pull Changes

```bash
git pull origin main
```

View All Branches

```bash
git branch -a
```

---

# Merge Conflict

Stage Resolved File

```bash
git add filename
```

Commit Resolution

```bash
git commit -m "Resolve merge conflict"
```

---

# Git Workflow

```text
Create Repository
        │
git init
        │
Create Files
        │
git status
        │
git add .
        │
git commit
        │
Create Branch
        │
git checkout -b feature/login
        │
Make Changes
        │
git commit
        │
git checkout main
        │
git merge feature/login
```

---

# Commands Learned So Far

| Command | Description |
|----------|-------------|
| git --version | Check Git version |
| git config --global user.name | Configure username |
| git config --global user.email | Configure email |
| git config --list | View Git configuration |
| git init | Initialize repository |
| git status | Check repository status |
| git add | Stage files |
| git commit -m | Create a commit |
| git log | Show commit history |
| git log --oneline | Compact commit history |
| git log --name-only | Show changed files |
| git log --graph --decorate | Show commit graph and branches |
| git branch | List branches |
| git branch branch-name | Create a new branch |
| git checkout branch-name | Switch branches |
| git checkout -b branch-name | Create and switch branch |
| git branch -d branch-name | Delete merged branch |
| git branch -D branch-name | Force delete branch |
| git merge branch-name | Merge branch |
| git merge --no-ff branch-name | Merge with merge commit |
| git merge --abort | Cancel merge |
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


# Collaboration Workflow

```text
Create Feature Branch
        │
Develop Feature
        │
git add
        │
git commit
        │
git push origin feature-name
        │
Create Pull Request
        │
Code Review
        │
Approval
        │
Merge to Main
```

---

# Fork Workflow

```text
Original Repository
        │
Fork
        │
Clone Fork
        │
Create Branch
        │
Modify Code
        │
Commit
        │
Push
        │
Pull Request
        │
Repository Owner Reviews
        │
Merge
```

---


# Enterprise Best Practices

- Never work directly on the `main` branch.
- Create a feature branch for every task.
- Write meaningful commit messages.
- Merge only after testing.
- Delete feature branches after merging.
- Review commit history before merging.
- Keep commits small and focused.

---

