# Git Troubleshooting

## GIT-001 Issue:Permission denied (publickey)

Checks:
ssh -T git@github.com

Root Cause:
SSH key not configured

Resolution:
Added SSH public key to GitHub

---

## GIT-002 Issue:Merge Conflict

Checks:
git status

Root Cause:
Same file modified in two branches

Resolution:
Resolved conflict manually