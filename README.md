# hazriqpedia.github.io – My Hugo Dev Blog ✍️

This site is powered by [Hugo](https://gohugo.io/) with the [PaperMod](https://github.com/adityatelange/hugo-PaperMod) theme, and deployed via GitHub Pages at:

🌐 **https://hazriqpedia.github.io**

## 🚀 Quick Start Guide

### Step 0: Clone (with the theme)
The theme is a git submodule, so clone with `--recurse-submodules`:
```bash
git clone --recurse-submodules https://github.com/hazriqpedia/hazriqpedia.github.io.git
# already cloned without it?
git submodule update --init --recursive
```

### Step 1: Create Post
```bash
git switch -c task/your-post-title
hugo new posts/your-post-title.md
```

### Step 2: Write & Preview Locally
```bash
hugo server --buildDrafts
```
Open: [http://localhost:1313](http://localhost:1313)

### Step 3: Publish
Set `draft = false` in the post front matter, push the branch, and merge it to `main` with a pull request. GitHub Actions handles the build and deploy automatically.

## 🚢 Deployment

```
task/* branch ──PR──▶ main ──▶ GitHub Actions (.github/workflows/hugo.yml) ──▶ GitHub Pages
```

- Every push to `main` builds the site with Hugo **0.171.1 extended** and deploys it — usually live within a minute.
- Check progress in the repo's **Actions** tab.
- The build uses `--buildFuture`, so a post with a future `date` is published straight away. Use `draft = true` to hold a post back.
- The `gh-pages` branch is from an older setup and is no longer used.

## 🛠️ Setup & Configuration

### Requirements
- [Hugo extended](https://gohugo.io/getting-started/installing/) — ideally the same version as CI (`brew install hugo`, check with `hugo version`)
- Git

### Site Configuration
Edit `hugo.toml` to customize:
- Site title/description
- Menus
- Social icons
- Theme settings (PaperMod)

Theme tweaks go in `layouts/` (template overrides) and `assets/css/extended/custom.css` (extra CSS). Don't edit `themes/PaperMod/` directly.

## ✍️ Content Management

### Writing Posts
1. Create with: `hugo new posts/title.md`
2. Edit the front matter (`title`, `date`, `tags`, `draft = false`)
3. Write your content in Markdown
4. Merge to `main` — deploy happens automatically

Front matter is TOML:
```toml
+++
title = "Post Title"
date = '2026-05-31T12:00:00+08:00'
draft = false
tags = ["AI", "LLM"]
+++
```

### Adding Pages
```bash
hugo new about.md
# or
hugo new about/_index.md
```

### Static Assets
- Put files in `static/`
- Example: `static/images/me.png` → use as `/images/me.png` in Markdown

### Removing Content
```bash
rm content/posts/my-old-post.md
```
Removing a post removes its live URL on the next deploy, so links to it will break.

## 🤖 Working with Claude Code

`CLAUDE.md` and `.claude/` hold the project notes and permissions for [Claude Code](https://claude.com/claude-code). The `publish` skill (`.claude/skills/publish/`) checks that no live page disappears before a change is pushed:
```bash
bash .claude/skills/publish/check.sh
```

## 🙌 Credits

- Generator: [Hugo](https://gohugo.io)
- Theme: [PaperMod](https://github.com/adityatelange/hugo-PaperMod)
