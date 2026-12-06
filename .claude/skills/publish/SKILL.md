---
name: publish
description: Commit, push and publish a change to hazriqpedia.github.io safely - check no live article disappears, push a task branch, merge to main, then confirm the GitHub Actions deploy and the live page. Use when the user asks to publish, deploy, ship a post, or push changes to the blog.
---

# Publish to hazriqpedia.github.io

The site deploys from `main` through `.github/workflows/hugo.yml` (GitHub Actions → GitHub Pages).
The old `gh-pages` branch is a leftover from an earlier setup and is not used. Never push to it.

## 1. Before committing

```bash
git fetch origin && git switch main && git pull --ff-only
git switch -c task/<short-name>        # repo convention: task/* branches
```

Make the change, then run the guard:

```bash
bash .claude/skills/publish/check.sh
```

It builds like CI (`--buildFuture`) and diffs the URLs against the live sitemap.
- `FAIL` → an existing page would disappear. Stop and tell the user why.
- `ADDED` should list only what the user meant to publish (new post, its tags pages, etc.).
- A post with a future `date` is published immediately because CI uses `--buildFuture`. Say so if one is added.

## 2. Commit and push

Commit with a short lowercase message in the repo's style (e.g. `add post: agentic ai`).

```bash
git push -u origin task/<short-name>
```

## 3. Merge to main

Preferred: open a PR from the task branch and merge it on GitHub (`gh pr create` if `gh` is installed,
otherwise give the user the compare link `https://github.com/hazriqpedia/hazriqpedia.github.io/compare/task/<short-name>?expand=1`).

Only if the user has asked Claude to publish directly:

```bash
git switch main && git merge --no-ff task/<short-name> && git push origin main
```

## 4. Confirm the deploy

```bash
curl -s "https://api.github.com/repos/hazriqpedia/hazriqpedia.github.io/actions/runs?per_page=1" \
  | python3 -c 'import json,sys; r=json.load(sys.stdin)["workflow_runs"][0]; print(r["head_sha"][:7], r["status"], r["conclusion"])'
```

Wait until the run for the pushed `main` SHA is `completed success` (usually under a minute).
Then check the live site: `curl -sI https://hazriqpedia.github.io/` (`last-modified` should be after the run) and
curl any new post URL for HTTP 200. Re-run `check.sh` - after a deploy it should show no ADDED and no FAIL.

Report the run result and the live URL. If the run failed, show its log link (`html_url`) and do not claim success.
