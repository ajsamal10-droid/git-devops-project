# git-devops-project — Version-Controlled DevOps Project

**DevOps Internship – Task 4:** Manage a DevOps project using Git best practices.

## Project contents
```
├── scripts/healthcheck.sh   # small DevOps utility script
├── docs/tasks.md            # log of all internship tasks (markdown)
├── .gitignore               # keeps logs, .env, node_modules, etc. out of Git
└── README.md
```

## Workflow used
```
main      ●────────────●───────────────●   (stable, tagged releases)
           \          /               /
dev         ●───●────●────●─────●────●      (integration branch)
                 \  /      \   /
feature/...       ●●        ●●
```
1. `main` holds stable, released code and is tagged (`v1.0.0`, `v1.1.0`).
2. `dev` is the integration branch.
3. Each change is built on a `feature/*` branch, merged into `dev` with a **pull request**, and `dev` is merged into `main` with another pull request.

## Commands I ran
```bash
git init && git add . && git commit -m "Initial commit"
git branch -M main
git remote add origin <repo-url> && git push -u origin main
git checkout -b dev && git push -u origin dev
git checkout -b feature/add-healthcheck-docs
# ...edit, commit...
git push -u origin feature/add-healthcheck-docs      # then open a PR into dev on GitHub
git checkout main && git pull
git tag -a v1.0.0 -m "First release" && git push origin v1.0.0
```

## Branches, pull requests and tags
See the **Branches**, **Pull requests** and **Tags/Releases** pages of this repository.

---

## Interview questions

**1. What is Git?**
A distributed version control system that records the history of changes to files. Every developer has a full copy of the repository, so you can work offline, branch cheaply, and collaborate safely.

**2. What is the difference between merge and rebase?**
`merge` joins two branches with a merge commit and keeps the real history. `rebase` replays your commits on top of another branch, giving a straight, linear history but rewriting commits. Don't rebase branches that others already use.

**3. What is a pull request?**
A request on GitHub to merge one branch into another. It shows the diff, allows review, comments and automated checks, and is how changes are approved before they reach `dev` or `main`.

**4. How do you resolve merge conflicts?**
Run the merge/pull, open the files with conflict markers (`<<<<<<<`, `=======`, `>>>>>>>`), choose or combine the correct code, remove the markers, then `git add` the files and `git commit` (or `git rebase --continue`). Test afterwards.

**5. What are Git tags?**
Named pointers to specific commits, usually used for releases such as `v1.0.0`. Annotated tags (`git tag -a`) store a message, author and date. Push them with `git push origin <tag>`.

**6. What is a Git workflow?**
An agreed way of using branches in a team, e.g. Git Flow (main, dev, feature, release, hotfix), GitHub Flow (short-lived branches + PRs into main) or trunk-based development. This project uses main + dev + feature branches with pull requests.

**7. Explain git stash.**
`git stash` temporarily saves uncommitted changes and gives you a clean working directory, so you can switch branches. `git stash pop` brings the changes back; `git stash list` shows saved stashes.

**8. What is the use of .gitignore?**
It lists files and folders Git should not track, such as `node_modules/`, logs, `.env` secrets, build output and OS files. It keeps the repo clean and prevents committing secrets.
