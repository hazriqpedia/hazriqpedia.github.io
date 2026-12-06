# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## What This Is

A Hugo static site blog ("Hazriq's Dev Chaos") using the [PaperMod](https://github.com/adityatelange/hugo-PaperMod) theme, deployed to GitHub Pages at `https://hazriqpedia.github.io`.

## Commands

```bash
# Create a new post
hugo new posts/your-post-title.md

# Local dev server (includes drafts)
hugo server --buildDrafts
```

## Deployment

Deployment is fully automated via GitHub Actions (`.github/workflows/hugo.yml`). Merging any branch into `main` triggers a build and deploy to GitHub Pages automatically — no manual steps needed.

To publish a post: set `draft = false`, merge to `main`.

- CI pins Hugo `0.171.1` extended (`HUGO_VERSION` in the workflow); keep local Hugo on the same version.
- CI builds with `--buildFuture`: a future-dated post goes live immediately. `draft = true` is the only way to hold one back.
- `gh-pages` is a stale branch from an older deploy setup — never push to it.
- Work on `task/*` branches and merge to `main` via PR (the repo's convention).
- Before pushing, run `bash .claude/skills/publish/check.sh` — it builds like CI and fails if any URL currently live would disappear. Use the `publish` skill for the full commit → deploy → verify flow.
- `.claude/settings.json` denies edits to `themes/` and `public/` and force pushes; pushing to `main` and merging ask first.

## Architecture

- **`content/posts/*.md`** — blog posts; use TOML front matter (`+++` delimiters)
- **`themes/PaperMod/`** — theme as a git submodule; never edit files here
- **`layouts/`** — theme overrides; takes precedence over `themes/PaperMod/layouts/`
- **`assets/css/extended/custom.css`** — extends PaperMod styles; currently overrides the line-clamp so post previews on the list page show full content instead of being truncated
- **`hugo.toml`** — site config: base URL, PaperMod params, nav menus, social icons, syntax highlighting

## Post Front Matter

Posts use TOML front matter with these fields:

```toml
+++
title = "Post Title"
date = '2025-10-21T18:54:27+08:00'
draft = false
tags = ["Tag1", "Tag2"]
series = ["Series Name"]   # optional — groups related posts
+++
```

The `archetypes/default.md` template pre-fills `date` and auto-formats `title` from the filename (kebab-case → Title Case), with `draft = true`.
