
# 🛡️ Protect Main - Complete Main Branch Protection

Script to set up robust protection for the `main` branch, blocking direct commits, pushes, and **merges**.

## ✨ Features

- 🚫 **Blocks direct commits** on main branch
- 🚫 **Blocks direct push** to main branch
- 🚫 **Blocks direct merges** on main branch (NEW)
- 🔒 **Automatic Git hooks** (pre-commit, pre-push, pre-merge-commit)
- 🛠️ **Safe aliases** for Git operations
- 💡 **Informative messages** with alternative workflows
- ✅ **Enforces Pull Requests** for changes to main

## 🚀 Installation and Usage

### Global installation
```bash
# Make executable and create global link
chmod +x protect-main.sh
sudo ln -sf $(pwd)/protect-main.sh /usr/local/bin/protect-main

# Use from any repository
protect-main
```

### Direct usage
```bash
# Run from the project directory
./protect-main.sh
```

## 🔒 Implemented Protections

### 1. 🚫 Pre-commit Hook
Blocks direct commits on main:
```bash
$ git commit -m "change on main"
🚫 COMMIT BLOCKED: You cannot commit directly to the 'main' branch
💡 Use feature branches for your changes
🔄 Switch to a feature branch: git checkout -b feature/my-change
🚀 Or use jira-pr: jira-pr LAN-123
```

### 2. 🚫 Pre-push Hook
Blocks direct push to main:
```bash
$ git push origin main
🚫 PUSH BLOCKED: You cannot push directly to the 'main' branch
💡 Use Pull Requests for changes to main
```

### 3. 🚫 Pre-merge-commit Hook (NEW)
Blocks direct merges on main:
```bash
$ git merge feature/my-branch
🚫 MERGE BLOCKED: You cannot merge directly into the 'main' branch
💡 Merges to main must be done via Pull Request
🔄 Correct workflow:
   1. Create feature branch: git checkout -b feature/my-change
   2. Make changes and commits in the feature branch
   3. Push the feature branch: git push origin feature/my-change
   4. Create Pull Request on GitHub
```

## 🛠️ Created Safe Aliases

### Basic safe commands:
```bash
git safe-commit -m "message"    # Safe commit (not on main)
git safe-push                   # Safe push (not from main)
git safe-merge feature-branch   # Safe merge (not on main)
git safe-pull                   # Safe pull (restricted on main)
```

### Management commands:
```bash
git check-branch                # Show current branch
git new-feature my-feature      # New branch from updated main
git quick-branch my-branch      # Quick new branch
git update-main                 # Safely update main
```

## 💡 Recommended Workflows

### 🎯 Full manual workflow:
```bash
# 1. Safely update main
git update-main

# 2. Create new feature branch
git new-feature my-new-feature

# 3. Make changes and commits
git safe-commit -m "feat: implement new feature"

# 4. Push the feature branch
git safe-push

# 5. Create Pull Request on GitHub web
```

### 🚀 Automated workflow with jira-pr:
```bash
# Automates the whole process from a Jira ticket
jira-pr LAN-123
```

## 🔧 Use Cases and Examples

### ✅ Allowed operations:
```bash
# On any branch that is NOT main
git checkout feature/my-branch
git commit -m "changes"         # ✅ Allowed
git push                        # ✅ Allowed
git merge another-feature       # ✅ Allowed
git pull                        # ✅ Allowed
```

### ❌ Blocked operations:
```bash
# On main branch
git checkout main
git commit -m "change"          # ❌ Blocked by pre-commit
git push                        # ❌ Blocked by pre-push
git merge feature/something     # ❌ Blocked by pre-merge-commit
git pull origin main            # ❌ Restricted by safe-pull
```

## 🐛 Troubleshooting

### Problem: "Hook does not run"
```bash
# Check that hooks exist and are executable
ls -la .git/hooks/pre-*
chmod +x .git/hooks/pre-commit .git/hooks/pre-push .git/hooks/pre-merge-commit
```

### Problem: "I want to temporarily disable"
```bash
# Temporarily rename hooks
mv .git/hooks/pre-commit .git/hooks/pre-commit.disabled
mv .git/hooks/pre-push .git/hooks/pre-push.disabled
mv .git/hooks/pre-merge-commit .git/hooks/pre-merge-commit.disabled

# Re-enable later
mv .git/hooks/pre-commit.disabled .git/hooks/pre-commit
mv .git/hooks/pre-push.disabled .git/hooks/pre-push
mv .git/hooks/pre-merge-commit.disabled .git/hooks/pre-merge-commit
```

### Problem: "I urgently need to merge"
```bash
# Option 1: Use GitHub Web (RECOMMENDED)
# - Create PR and merge from web interface

# Option 2: Temporary bypass (EMERGENCIES ONLY)
git merge --no-verify feature/my-branch  # Skips hooks
```

## ⚠️ Important Considerations

### 🎯 **Main Goal**
Enforce that **ALL** changes to main go through Pull Request, ensuring:
- 👥 **Mandatory Code Review**
- 🧪 **Automatic CI/CD**
- 📚 **Clean and traceable history**
- 🛡️ **Protection against human errors**

### 🔄 **Updating Main**
- ✅ **Correct**: `git update-main` (fetch only)
- ❌ **Incorrect**: `git pull` on main (may merge)
- 💡 **Reason**: Main should only be updated via Pull Request

### 🚀 **Tool Integration**
- Compatible with `jira-pr LAN-123`
- Works with any CI/CD workflow
- Respects GitHub branch protection settings

## 📈 Benefits

### For the team:
- 🛡️ **Main branch always stable**
- 👥 **Mandatory code review**
- 📊 **Clean Git history**
- 🚫 **Prevents accidents**

### For the project:
- 🧪 **CI/CD always runs**
- 📚 **Automatic documentation** via PRs
- 🔍 **Complete change traceability**
- ⚡ **Safer deployments**

## 🔗 See Also

- [jira-pr](../create-pr-from-jira.sh) - Complete PR automation from Jira
- [GitHub Branch Protection](https://docs.github.com/en/repositories/configuring-branches-and-merges-in-your-repository/defining-the-mergeability-of-pull-requests/about-protected-branches) - Server-level protection
