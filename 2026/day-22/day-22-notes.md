# Day 22 - Git Notes

## 1. Difference Between `git add` and `git commit`

- `git add` moves selected changes from the working directory to the staging area.
- `git commit` saves the staged changes as a commit in the repository history.

**Example:**
```bash
git add git-commands.md
git commit -m "Update Git commands reference"
```

## 2. Purpose of the Staging Area

The staging area allows us to review and select which changes should be included in the next commit.

It helps us:
- Select specific files or changes.
- Group related changes into one commit.
- Avoid committing unwanted or incomplete changes.

## 3. What Information Does `git log` Show?

The `git log` command displays the commit history of a repository.

It provides:
- Commit hash
- Author name
- Commit date
- Commit message

The `git log --oneline` command displays a shorter version of the commit history.

## 4. Purpose of the `.git` Directory

The `.git` directory stores Git's internal data, including repository configuration, objects, references, and commit history.

If the `.git` directory is deleted, the project files remain, but Git tracking and the repository's local history are lost for that directory.

## 5. Difference Between Working Directory, Staging Area, and Repository

- **Working Directory:** The location where we create, edit, and delete project files.
- **Staging Area:** The area where we prepare selected changes before committing.
- **Repository:** The place where Git permanently records committed snapshots and project history.

**Git Workflow:**

Working Directory -> Staging Area -> Repository

```bash
git add <file-name>
git commit -m "Your commit message"
```

## Learning Outcome

Completed hands-on practice with Git installation verification, configuration, repository initialization, staging, committing, reviewing changes, commit history, branching, remote commands, restoring changes, and stashing.