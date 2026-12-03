# Agents

This file provides guidance to agents when working with code in this repository.

## Commands

```bash
npm start          # dev server (hot reload) at localhost:1234
npm run build      # production build → dist/
```

No test suite exists for this project.

## Git workflow

Commit changes freely, but **do not `git push` unless explicitly asked**. Pushing to `main` triggers a Netlify deployment to the live site.

## Architecture

This is a personal website ([luispedro.org](https://luispedro.org)) built with **elm-pages v2** and deployed on Netlify.

### Two sources of content

**1. Markdown files in `content/`** — Most pages on the site. They are served by the catch-all route `src/Page/SPLAT__.elm`, which globs all `.md` files at build time using `SiteMarkdown.mdFiles`. Each file has YAML front matter with at minimum a `title` field.

**2. Elm source in `src/Page/`** — A few pages are coded directly in Elm:
- `src/Page/Index.elm` — The front page. The "Upcoming Travels & Talks" section and the short bio blurb live here as inline strings, **not** in `content/`. When updating upcoming events, edit this file.
- `src/Page/Publications.elm` — Reads `papers.yaml` and renders the full publication list.

### Publications workflow

Publications are stored in `papers.yaml` (one YAML list). The `/update-papers <DOI>...` skill (`.claude/skills/update-papers/`) automates the steps below and also refreshes the citation counts on `/publications`. To add a new paper:
1. Run `python add-paper-stub.py <DOI>` — fetches metadata from CrossRef and appends the entry to the end of `papers.yaml`
2. Manually verify the appended entry, moving it up if needed to keep the file in ascending date order
3. Announce it in the news feed: add a dated line to **both** `src/Page/Index.elm` and `content/news.md` (see the mirror rule below). `papers.yaml` does not feed the news feed, so this step is easy to forget — six papers were once missed this way. The house format is:

   ```
   **Aug 1** Our paper [Title](https://doi.org/DOI) is published in *Journal*.
   **May 12** Our preprint [Title](https://doi.org/DOI) is posted on bioRxiv.
   ```

   Use `Our review` for reviews. Entries within a year run in descending date order.

The `Publications.elm` module decodes the YAML and highlights papers where Luis is first or last author (`isFirstLast: true`). An optional `comment` field renders a note below the citation.

Every entry **must** carry a `Date` (`'YYYY-MM-DD'`, quoted) alongside `Year`; the build fails otherwise. `papersLPC` sorts on `(Year, Date)` and reverses, so the displayed order does not depend on where the entry is pasted into the file — but keep the file itself in ascending date order anyway, so that diffs stay readable. `add-paper-stub.py` emits `Date` already.

### Key modules

- `src/SiteMarkdown.elm` — Markdown rendering helpers (`mdFiles` glob, `mdToHtml`, `mdToInlineHtml`).
- `src/Shared.elm` — Site-wide layout (navbar, Bootstrap CDN, analytics).
- `src/Publications.elm` — YAML decoder and HTML rendering for publications.

### Résumé page and its charts

`content/resume.md` is a one-page summary of the CV PDF (`public/vita.pdf`, built in `../vita`). Its two charts, `public/images/citations-h-index.svg` and `talks-by-year.svg`, are made in `../vita` alongside the CV's own figures (`citations.py`, and `make-talks-summary.py --style figure`) and copied here unchanged:

```bash
cp ../vita/citations-h-index.svg ../vita/talks-by-year.svg public/images/
```

The headline numbers in `resume.md` (citations, h-index, talks, countries) are copied by hand from what those scripts print (`make-talks-summary.py --stats` for the talks). Update them, and the charts, when the citation counts or talks change.

### Content vs. front-page travel section

There are **two** travel-related files that must be kept in sync:
- `content/travel.md` — The `/travel` page (upcoming events archive).
- `src/Page/Index.elm` (around line 111) — The "Upcoming Travels & Talks" section on the front page.

When adding or removing events, update **both**.

### News archive mirrors the front page

`content/news.md` (the `/news` page) is a **mirror** of the "Past News & Travels"
section of `src/Page/Index.elm`, plus the older years that have scrolled off the
front page. When adding a news item (an event, a paper, a preprint), add it to
`src/Page/Index.elm` and copy the same year sections into `content/news.md`.
