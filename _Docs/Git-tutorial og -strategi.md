Link to the repository: https://github.com/esbpo/MuseumExperience
# Git Tutorial and Workflow for Our Game Project
## 0.0 Key sections
The most important sections (need to know) to read is section **1, 3 and 4**. The others are more nice to know than need to know. Refer to section 6.1 for specific commands and section 2 for a deeper explanation. Section 5 is situational, and is only necessary if there is an issue.
Primary rule: If in doubt, **ask!**

## 1. Understanding Git
### 1.1 What Git Is
Git is a version control system that tracks changes to files over time. It allows us to work on different features independently, share our work, and recover previous versions when something goes wrong.

GitHub hosts our remote repository and provides tools for collaboration, such as pull requests and code reviews. Git and GitHub are not the same thing: Git works locally, even without an internet connection.

### 1.2 Working Directory
The working directory is the project as it currently exists on your computer. It contains the files you are editing, including scripts, scenes, resources, and project settings.

Changes made here are not automatically recorded in Git.

### 1.3 Staging Area
The staging area contains the changes selected for the next commit. It lets us choose exactly which changes to include, rather than committing every modified file at once.

Use `git add` to stage changes.

### 1.4 Local Repository and Commits
The local repository stores the project's history: commits, branches, and other version control information.

A **commit** is a snapshot of the staged changes, accompanied by a message describing them. Commits are stored locally until pushed to GitHub.

### 1.5 Remote Repository
The remote repository is the shared version of the project hosted on GitHub. It allows team members to exchange commits.

- **Push:** Send local commits to the remote.
- **Fetch:** Download information about remote changes without integrating them into your current branch.
- **Pull:** Fetch and integrate remote changes into your current branch.

Each developer has their own local repository. Changes do not automatically appear on other developers' computers.

### 1.6 How Changes Move Through Git
The normal path for a change is:

1. Edit files in the working directory.
2. Stage the desired changes.
3. Commit the staged changes to the local repository.
4. Push the commits to GitHub.
5. Other developers fetch and pull the changes into their local repositories.

A commit does not automatically include unstaged changes, and a commit does not automatically reach GitHub.

## 2. Essential Git Commands
### 2.1 Inspecting the Repository
Use these commands frequently, especially before and after performing other Git operations.

| Command             | Purpose                                              |
| ------------------- | ---------------------------------------------------- |
| `git status`        | Show the current branch and the state of files.      |
| `git diff`          | Show unstaged changes.                               |
| `git diff --staged` | Show staged changes that will enter the next commit. |
| `git log --oneline` | Show a compact commit history.                       |
| `git branch`        | List local branches.                                 |

**Habit:** When unsure what state your repository is in, run `git status` first.

### 2.2 Staging and Committing Changes
```bash
git add path/to/file
git add .
git diff --staged
git commit -m "Add player movement"
```

- `git add path/to/file` stages a specific file.
- `git add .` stages changes under the current directory. Check the result carefully, especially when working in the project root.
- `git diff --staged` lets you review the changes before committing.
- `git commit -m "message"` creates a commit from the staged changes.

Prefer small, focused commits that represent one logical change. For example, a commit that fixes player movement is easier to understand and revert than one that also modifies unrelated UI and audio files.

### 2.3 Fetching, Pulling, and Pushing
```bash
git fetch
git pull
git push
```

- `git fetch` retrieves remote updates without changing your current branch's files.
- `git pull` retrieves and integrates updates into your current branch. Depending on configuration, integration may use merging or rebasing.
- `git push` publishes your local commits to the remote branch.

Before starting work, ensure your local `main` branch is up to date. If a push is rejected because the remote has newer commits, fetch and integrate those changes before trying again.

Some graphical Git clients offer a **Sync** button. Its exact behavior depends on the client; it is not a standard Git command.

### 2.4 Branching and Switching Branches
A branch is a movable reference to a commit. Branches let us develop features or fix bugs independently without immediately changing `main`.

```bash
git branch
git switch main
git switch -c feature/player-movement
```

- `git branch` lists local branches.
- `git switch branch-name` switches to an existing branch.
- `git switch -c branch-name` creates and switches to a new branch.

Use a separate branch for each substantial feature or bug fix. Before switching branches, check your working directory and make sure you will not accidentally carry unfinished changes into other work.

### 2.5 Merging Branches
Merging integrates changes from one branch into another.

To merge `feature/player-movement` into `main` locally **(don't actually do this)**:

```bash
git switch main
git pull
git merge feature/player-movement
```

This example assumes the feature branch is available locally and `main` is up to date. In our normal workflow, we will integrate feature branches through GitHub pull requests instead.

If Git cannot combine changes automatically, it reports a merge conflict. Resolve the conflict, test the result, and complete the merge.

### 2.6 Undoing Mistakes
Choose the command based on what you want to undo.

| Command                             | Effect                                                                                                         |
| ----------------------------------- | -------------------------------------------------------------------------------------------------------------- |
| `git restore path/to/file`          | Discard unstaged changes to a tracked file.                                                                    |
| `git restore --staged path/to/file` | Unstage a file while keeping its edits.                                                                        |
| `git revert COMMIT_ID`              | Create a new commit that reverses an earlier commit.                                                           |
| `git reset`                         | Move the current branch reference and, depending on the options, change the staging area or working directory. |

**Warning:** `git restore` can permanently discard uncommitted edits. `git reset --hard` can discard both staged and unstaged changes. **Do not use destructive commands unless you understand what will be lost**.

For commits that have already been pushed and shared, prefer `git revert` over rewriting shared history.

### 2.7 Advanced: Cherry-Picking
`git cherry-pick` applies the changes introduced by a specific commit to the current branch, creating a new commit.

```bash
git switch main
git cherry-pick COMMIT_ID
```

This is useful when a particular fix is needed on another branch without merging the entire source branch.

Cherry-picking is not part of our normal workflow. Prefer feature branches and pull requests unless there is a specific reason to transfer an individual commit.
# 3. Our Standard Workflow
Our standard workflow is to create a feature branch, commit changes locally, push the branch to GitHub, and merge it into `main` through a pull request.
### 3.1 Starting a Task

Start with an up-to-date `main` branch.

```bash
git switch main
git pull
git switch -c feature/player-movement
```

Choose a branch name that describes the task. Avoid starting substantial work directly on `main`.

### 3.2 Making and Committing Changes
Make changes in Godot, then review and commit them.

```bash
git status
git diff
git add path/to/changed-file
git diff --staged
git commit -m "Add player movement"
```

Repeat as needed. Commit related changes together, and avoid including unrelated work in the same commit.

Test your changes in Godot before sharing them.

### 3.3 Sharing Work
Push your feature branch to GitHub.

```bash
git push -u origin feature/player-movement
```

The `-u` option sets the upstream branch, making subsequent pushes simpler:

```bash
git push
```

After pushing, open a pull request on GitHub targeting `main`.

### 3.4 Reviewing and Merging
A pull request (PR) proposes integrating one branch into another. It lets the team inspect changes, discuss implementation details, and identify problems before merging.

Our process is:

1. Open a PR targeting `main`.
2. Review the code and relevant Godot scenes or resources.
3. Address feedback and test the changes.
4. Merge the PR once the agreed requirements are met.
5. Delete the feature branch when it is no longer needed.

### 3.5 Keeping a Branch Up to Date
While working on a feature, other changes may be merged into `main`. To incorporate them while on your feature branch:

```bash
git fetch origin
git merge origin/main
```

Resolve conflicts if necessary, test the result, and push the updated branch.

For beginners, merging `main` into a feature branch is a straightforward default.

# 4. Git Strategy for Our Game Project
## 4.1 Branching Strategy
We will use a simple feature-branch workflow.

- `main` contains the integrated, working version of the game.
- `feature/description` branches contain new features.
- `fix/description` branches contain bug fixes.

Work on a separate branch for each substantial task. Do not commit directly to `main`.

## 4.2 Branch and Commit Naming
Use kebab-case (lowercase names with hyphens).

Examples:

- `feature/player-movement`
- `feature/inventory-ui`
- `fix/enemy-collision`
- `fix/audio-volume`

Commit messages should briefly describe the change and start with an action verb.

Examples:

- `Add player movement`
- `Fix enemy collision`
- `Update inventory UI`
- `Remove unused audio resource`

Consistency matters more than enforcing a complicated naming convention.

*TL-DR: keep names and messages short and descriptive*

## 4.3 Pull Requests and Code Review
All changes to `main` should go through a GitHub pull request.

- Keep PRs focused and reasonably small.
- Explain what changed and how it was tested.
- Have at least one other team member review the changes when practical.
- Test the game in Godot before merging.
- Do not merge while known serious issues remain unresolved.

If GitHub branch protection is available and appropriate for the repository, protect `main` against direct pushes.

## 4.4 Merge Policy
Use GitHub's **Squash and merge** option as the default.

This combines a feature branch's commits into one commit on `main`, keeping the main history compact. Individual commits remain available on the feature branch and in the PR history.

After merging, delete the feature branch. Start new work from the updated `main`.

## 4.5 Merge Conflicts
A merge conflict occurs when Git cannot automatically reconcile changes, often because multiple branches modified overlapping parts of the same file.

To resolve a conflict (Using VSCode is the easiest way):
1. Read the conflict carefully and determine which changes should be preserved.
2. Edit the file to produce the intended result.
3. Remove conflict markers such as `<<<<<<<`, `=======`, and `>>>>>>>`.
4. Test the result in Godot.
5. Stage the resolved file and complete the merge or commit the resolution, as appropriate.

For conflicts involving Godot scenes or other complex resources, ask the person who made the other changes for help rather than blindly choosing one version.

## 4.6 Game Assets and Binary Files
Godot projects contain both text-based and binary files.

- **Text-based files**, such as `.gd` scripts and `.tscn` scenes, can often be merged, although conflicts may still require manual work.
- **Binary files**, such as many textures, audio files, and 3D models, generally cannot be merged meaningfully by Git.

Coordinate when editing the same scene, resource, or level. If a file is difficult to merge, agree on who will edit it.

Never resolve a conflict by blindly overwriting a scene or resource: doing so can remove another person's work.

## 4.7 `.gitignore`
The `.gitignore` file specifies files and directories that Git should not track. There is already a `.gitignore` file, and it should not be touched.

# 5. Troubleshooting and Recovery
When something goes wrong, stop and inspect the repository before running additional commands.

```bash
git status
git log --oneline -5
```

**If you are unsure what to do, ask for help before using destructive commands!**

## 5.1 I Staged the Wrong Files
Unstage a file without discarding its changes:

```bash
git restore --staged path/to/file
```

To unstage everything:

```bash
git restore --staged .
```

## 5.2 I Committed to the Wrong Branch
If the commit has not been pushed, do not immediately reset or delete anything. First, preserve the commit on the correct branch.

For example, if you accidentally committed on `main`:

```bash
git branch feature/my-work
git switch feature/my-work
```

The new branch points to the commit, preserving it. Then coordinate before moving `main` back to its previous state.

If the commit has already been pushed, ask the team before changing shared history.

## 5.3 I Have Merge Conflicts
Run:

```bash
git status
```

Git will identify conflicted files. Resolve them as explained in 4.5, stage the resolved files, and follow the instructions for the operation in progress.

```bash
git add path/to/resolved-file
```

If you want to abandon an in-progress merge, `git merge --abort` may restore the pre-merge state. Check `git status` first and preserve uncommitted work before attempting recovery.

## 5.4 I Need to Undo a Commit
If the commit has already been shared, use:

```bash
git revert COMMIT_ID
```

This creates a new commit that reverses the selected commit.

If the commit has not been pushed, there are other options, but check whether you need to preserve its changes before resetting anything.

## 5.5 I Think I Lost My Work
Do not run `git reset --hard`, delete branches, or clean untracked files.

First, check:

```bash
git status
git log --oneline --all
git reflog
```

The reflog records recent movements of local branch references and may help locate commits that are no longer visible in the usual history.

Git cannot recover every uncommitted change. If the work was never committed, check the editor, local backups, or other recovery options before making further changes.

# 6. Quick Reference

## 6.1 Common Command Sequences
**Start a task**

```bash
git switch main
git pull
git switch -c feature/my-task
```

**Save a change**

```bash
git status
git add path/to/file
git diff --staged
git commit -m "Describe the change"
```

**Share a branch**

```bash
git push -u origin feature/my-task
```

Then open a PR on GitHub.

**Update a feature branch with the latest `main`**

```bash
git fetch origin
git merge origin/main
```

**Discard unstaged changes to a file**

```bash
git restore path/to/file
```

This permanently discards those edits.

## 6.2 Rules to Remember
1. Run `git status` whenever you are unsure what state your repository is in.
2. Never commit directly to `main`; use a feature branch.
3. Review staged changes before committing.
4. Commit focused changes with descriptive messages.
5. Push your work and use pull requests to integrate it.
6. Test your changes in Godot before merging.
7. Coordinate before editing the same scenes or complex resources.
8. Never use destructive Git commands without understanding their effects.
9. If you encounter a problem you do not understand, stop and ask before attempting recovery.
