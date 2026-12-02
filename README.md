# ASSET Research Group Website

Source repository for the **ASSET (Automated Systems SEcuriTy) Research Group** website, hosted on GitHub Pages at [https://asset-group.github.io](https://asset-group.github.io).

Built with [Jekyll](https://jekyllrb.com/) (`github-pages`), Bootstrap 4, and Quasar/Vue cards for Disclosures and Testbeds.

## Site Sections

Navigation is configured in `_config.yml`:

| Nav Item | Source | Description |
| --- | --- | --- |
| **Home** | `index.html` | Group overview, latest 5 news items (`_posts/`), active projects (`_projects/`), and people (`#people`) |
| **People** | `index.html` (`#people`), `people.html` | Group members grouped by role, driven by `_data/people.yml` |
| **Research** | `research.html`, `_projects/` | Research area cards and individual project pages |
| **Selected Publications** | `publications.html`, `_includes/pubs.html` | Publication list generated from `bib/pubs.bib` with PDF links under `papers/` |
| **Code** | `code.md` | Open-source software artifacts organized by research area |
| **Disclosures** | `cves.md`, `disclosures/` | Vulnerability disclosures (`disclosures/disclosures.html` embedded via iframe + per-disclosure pages) |
| **Testbeds** | `testbeds.md`, `testbeds/` | Research testbeds (`testbeds/testbeds.html` embedded via iframe + per-testbed pages) |
| **Service** | `service.md` | Editorial boards, review boards, and conference committee service |

Older news items and blog posts are archived at `/blog.html` (`blog.html`).

## Repository Structure

```text
.
├── _config.yml          # Site metadata, navigation bar, roles, and collections
├── _data/
│   └── people.yml       # Group members (faculty, researchers, students, collaborators, alumni)
├── _includes/           # Reusable Liquid partials (including generated pubs.html)
├── _layouts/            # Page layouts (default, default_disclosure, post, project)
├── _posts/              # News items and blog posts (YYYY-MM-DD-title.md)
├── _projects/           # Research project pages and cards
├── bib/
│   ├── pubs.bib          # Master BibTeX bibliography
│   └── publications.tmpl # Jinja template used by bibble to render _includes/pubs.html
├── css/ & js/           # Stylesheets and client-side scripts
├── disclosures/         # Disclosures card index (disclosures.html) and per-disclosure subdirectories
├── img/                 # Site logos, assets, and member headshots (img/people/)
├── papers/              # Hosted paper PDFs (including year subdirectories such as papers/2026/)
├── testbeds/            # Testbeds card index (testbeds.html) and per-testbed subdirectories
├── index.html           # Front page
├── blog.html            # Full news/blog archive
├── code.md              # Open-source artifacts page
├── cves.md              # Disclosures wrapper page
├── people.html          # Standalone people page
├── publications.html    # Publications page (includes _includes/pubs.html)
├── research.html        # Research projects index
├── service.md           # Academic service page
├── testbeds.md          # Testbeds wrapper page
├── Gemfile              # GitHub Pages / Jekyll dependencies
├── Makefile             # Build, serve, and bibliography generation targets
└── mk_bibpage.sh        # Regenerates _includes/pubs.html from bib/pubs.bib
```

## Updating Content

### Publications
1. Place the paper PDF in `papers/` (e.g., `papers/2026/Paper.pdf`).
2. Add the BibTeX entry to `bib/pubs.bib` (with `url = {./papers/...}` if hosting the PDF).
3. Regenerate `_includes/pubs.html` using [bibble](https://github.com/sampsyo/bibble):
   ```bash
   ./mk_bibpage.sh
   # or
   make _includes/pubs.html
   ```
4. Commit `bib/pubs.bib`, `_includes/pubs.html`, and the PDF. *(GitHub Pages does not run `bibble`, so `_includes/pubs.html` must be committed.)*

### News & Blog Posts
Create `_posts/YYYY-MM-DD-short-title.md` with YAML front matter:

```yaml
---
title: "Post Title"
layout: post
shortnews: true      # Omit for a full blog post with its own page
icon: newspaper-o    # Optional Font Awesome 4 icon name
date: YYYY-MM-DD
---
```

The front page displays the latest `front_page_news` (currently `5`) entries; all entries appear on `blog.html`.

### People
Add or edit an entry in `_data/people.yml` and place the portrait image in `img/people/`:

```yaml
member_key:
  display_name: "Full Name"
  role: grad                 # Defined in _config.yml (faculty, visitor, postdoc, grad, alum, collab, ra, urop)
  bio: "PhD Student"
  image: /img/people/photo.jpg
  webpage: "https://example.com"  # Optional
  year: "2025 - "                 # Optional
```

Front-page column grouping and image visibility are controlled by `role-tables` in `index.html`.

### Research Projects
Add or edit a Markdown file in `_projects/` with front matter:
- `title`, `description`, `people` (keys from `_data/people.yml`), `layout: project`, `last-updated` (`YYYY-MM-DD`)
- Optional: `image`, `notitle: true`, `status: inactive` (hides from front page), `link` (external URL), `no-link: true`

### Disclosures & Testbeds
- **Disclosures**: Add the disclosure page and assets under `disclosures/<name>/`, then add a card in `disclosures/disclosures.html`.
- **Testbeds**: Add the testbed page and assets under `testbeds/<name>/`, then add a card in `testbeds/testbeds.html`.

### Code & Service
Edit `code.md` and `service.md` directly.

## Local Preview & Deployment

### Using Jekyll / Make
Requires Ruby with Bundler/Jekyll (`bundle install`) and Python [bibble](https://github.com/sampsyo/bibble) (`pip install bibble`) for bibliography updates:

```bash
make build   # Regenerates _includes/pubs.html and builds _site/
make serve   # Serves locally at http://127.0.0.1:5000 (override with SERVE_PORT=...)
```

*(Note: `run-docker-build.sh` and `run-docker-serve.sh` remain in the repository as legacy Docker helpers.)*

### Publishing
Pushing to the `master` branch automatically triggers GitHub Pages to build and deploy the site to [https://asset-group.github.io](https://asset-group.github.io).

## License & Attribution

Originally adapted from the University of Washington [research-group-web](https://github.com/uwsampa/research-group-web) template. Licensed under [Creative Commons Attribution-NonCommercial 4.0 International](LICENSE).
