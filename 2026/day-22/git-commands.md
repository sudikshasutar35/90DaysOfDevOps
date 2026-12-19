# Git Commands Reference

A personal reference guide for Git commands learned during the 90DaysOfDevOps challenge.

## 1. Setup & Configuration

### 1.1 Check Git Version
- **Command:** `git --version`
- **Purpose:** Checks the installed Git version.
- **Example:** `git --version`

### 1.2 Configure Git Username
- **Command:** `git config --global user.name "Sudiksha Sutar"`
- **Purpose:** Sets the username used to identify commits.
- **Example:** `git config --global user.name "Sudiksha Sutar"`

### 1.3 Configure Git Email
- **Command:** `git config --global user.email "sudikshasutar@gmail.com"`
- **Purpose:** Sets the email address associated with Git commits.
- **Example:** `git config --global user.email "sudikshasutar@gmail.com"`

### 1.4 View Git Configuration
- **Command:** `git config --global --list`
- **Purpose:** Displays all global Git configuration settings.
- **Example:** `git config --global --list`

## 2. Basic Workflow

### 2.1 Initialize a Repository
- **Command:** `git init`
- **Purpose:** Initializes a new Git repository in the current directory.
- **Example:** `git init`

### 2.2 Check Repository Status
- **Command:** `git status`
- **Purpose:** Displays the current state of the working directory and staging area.
- **Example:** `git status`

### 2.3 Stage a Specific File
- **Command:** `git add <file-name>`
- **Purpose:** Adds changes from a specified file to the staging area.
- **Example:** `git add git-commands.md`

### 2.4 Stage All Changes
- **Command:** `git add .`
- **Purpose:** Stages all changes in the current directory and its subdirectories.
- **Example:** `git add .`

### 2.5 Commit Changes
- **Command:** `git commit -m "<commit-message>"`
- **Purpose:** Saves staged changes as a new commit in the repository.
- **Example:** `git commit -m "Add Git commands reference"`

## 3. Viewing Changes

### 3.1 View Unstaged Changes
- **Command:** `git diff`
- **Purpose:** Displays changes in tracked files that have not yet been staged.
- **Example:** `git diff`

### 3.2 View Staged Changes
- **Command:** `git diff --staged`
- **Purpose:** Displays changes added to the staging area and ready to commit.
- **Example:** `git diff --staged`

### 3.3 View Commit History
- **Command:** `git log`
- **Purpose:** Displays detailed information about previous commits.
- **Example:** `git log`

### 3.4 View Compact Commit History
- **Command:** `git log --oneline`
- **Purpose:** Displays commit history in a compact, single-line format.
- **Example:** `git log --oneline`

## 4. Additional Useful Git Commands

### 4.1 Rename a Branch
- **Command:** `git branch -M <new-branch-name>`
- **Purpose:** Renames the current branch.
- **Example:** `git branch -M main`

### 4.2 List Branches
- **Command:** `git branch`
- **Purpose:** Displays all local branches.
- **Example:** `git branch`

### 4.3 Show the Latest Commit
- **Command:** `git show`
- **Purpose:** Displays details and changes introduced by the latest commit.
- **Example:** `git show`

### 4.4 Compare Two Commits
- **Command:** `git diff <commit-1> <commit-2>`
- **Purpose:** Displays differences between two commits.
- **Example:** `git diff HEAD~1 HEAD`

## 5. Branching & Remote Commands

### 5.1 Create and Switch to a New Branch
- **Command:** `git switch -c <branch-name>`
- **Purpose:** Creates a new branch and switches to it.
- **Example:** `git switch -c feature-update`

### 5.2 Switch Between Branches
- **Command:** `git switch <branch-name>`
- **Purpose:** Switches to an existing branch.
- **Example:** `git switch master`

### 5.3 Delete a Merged Branch
- **Command:** `git branch -d <branch-name>`
- **Purpose:** Deletes a local branch that has been merged.
- **Example:** `git branch -d feature-update`

### 5.4 View Remote Repositories
- **Command:** `git remote -v`
- **Purpose:** Displays the URLs of configured remote repositories.
- **Example:** `git remote -v`

### 5.5 Clone a Repository
- **Command:** `git clone <repository-url>`
- **Purpose:** Creates a local copy of a remote repository.
- **Example:** `git clone https://github.com/user/repository.git`

### 5.6 Fetch Remote Changes
- **Command:** `git fetch <remote-name>`
- **Purpose:** Downloads updates from a remote repository without integrating them into the current branch.
- **Example:** `git fetch origin`

### 5.7 Pull Remote Changes
- **Command:** `git pull <remote-name> <branch-name>`
- **Purpose:** Fetches and integrates changes from a remote branch into the current branch.
- **Example:** `git pull origin master`

### 5.8 Push Local Commits
- **Command:** `git push <remote-name> <branch-name>`
- **Purpose:** Uploads local commits to a remote repository.
- **Example:** `git push origin master`

## 6. Undo Changes & Stash Commands

### 6.1 Discard Unstaged Changes
- **Command:** `git restore <file-name>`
- **Purpose:** Discards unstaged changes in a specified tracked file.
- **Example:** `git restore git-commands.md`
- **Note:** This permanently discards the unstaged changes in that file.

### 6.2 Unstage a File
- **Command:** `git restore --staged <file-name>`
- **Purpose:** Removes a file from the staging area without deleting its working directory changes.
- **Example:** `git restore --staged git-commands.md`

### 6.3 Temporarily Save Changes
- **Command:** `git stash`
- **Purpose:** Temporarily saves tracked changes and restores a clean working directory.
- **Example:** `git stash`

### 6.4 Include Untracked Files in a Stash
- **Command:** `git stash -u`
- **Purpose:** Temporarily saves tracked and untracked files.
- **Example:** `git stash -u`

### 6.5 View Stashed Changes
- **Command:** `git stash list`
- **Purpose:** Displays all saved stashes.
- **Example:** `git stash list`

### 6.6 Restore Stashed Changes
- **Command:** `git stash pop`
- **Purpose:** Applies the latest stash and removes it from the stash list if successfully applied.
- **Example:** `git stash pop`

### 6.7 Apply a Stash Without Removing It
- **Command:** `git stash apply`
- **Purpose:** Applies the latest stash while keeping it in the stash list.
- **Example:** `git stash apply`

## Learning Progress

- Verified Git installation and version.
- Configured Git username and email.
- Initialized a local Git repository.
- Explored the hidden `.git` directory.
- Learned Git setup, configuration and basic workflow commands.
- Practised staging and committing changes.
- Learned how to view changes and commit history.
- Explored additional Git branch and comparison commands.
- Learned branch switching and remote repository commands.
- Learned how to restore changes and temporarily save work using Git stash.

**Note:** This reference will be updated regularly as I learn new Git commands throughout the 90DaysOfDevOps challenge.