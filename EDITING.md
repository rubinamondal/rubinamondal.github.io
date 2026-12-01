# How to edit this website

You don't need to know how to code. Almost everything you will want to change is plain text
in a few files. Edit them on github.com, save ("Commit changes"), and the site updates in about a minute.

## The golden rule

**Words and lists live in `_data/`. Pages live in the top folder. Design lives in `assets/css/`.**
If you only touch `_data/`, you can't break the design.

## How to edit a file on github.com

1. Open the repository on github.com and click the file, for example `_data/news.yml`.
2. Click the pencil icon (Edit this file).
3. Make your change. Keep the spaces at the start of each line exactly as they are.
4. Click **Commit changes**, add a short note such as "Add new paper", and confirm.
5. Wait about a minute and refresh the website.

## Where things are

| I want to change… | Edit this file |
|---|---|
| Email, Google Scholar, ORCID, LinkedIn, the "Open to Work" badge (these links also make the link row on Home and About) | `_data/profile.yml` |
| The menu | `_data/navigation.yml` |
| Papers | `_data/publications.yml` |
| News on the home page | `_data/news.yml` |
| The four story plates on the About page (words and pictures) | `_data/plates.yml` |
| About page intro and "Three things I hold to" | `_data/about.yml` |
| Research themes | `_data/research.yml` |
| The lab I'm building, and the research question and "next five years" at the top of Research | `_data/lab.yml` (`question`, `directions`) |
| The "Hiring, collaborating, or looking for a speaker?" ending on Home and Research | `_includes/closing.html` |
| Education and career | `_data/timeline.yml` |
| Grants, teaching, talks, service, journals reviewed for, skills | `_data/grants.yml`, `teaching.yml`, `talks.yml`, `service.yml`, `reviewing.yml`, `skills.yml` |
| Colours and fonts | `assets/css/tokens.css` (top of the file) |

## Common tasks

**Add a paper.** Open `_data/publications.yml`. Copy a whole block, from `- year:` down to `status:`, paste it
at the top of the list, and change the words. Put the DOI without `https://doi.org/`.
`thread` is `dogs` or `fish`. `theme` links it to a research theme (`bond`, `shelters`, `feeders` or `fish`).

**Add news.** Open `_data/news.yml`, copy one item to the top and edit it. The home page shows the first three.

**Swap a photo.** Upload the new photo to `assets/images/photos/` with the same name as the old one,
in two sizes ending in `-800.webp` and `-1600.webp`. Or upload new names and change the `photo:` line in the data file.

**Change or hide the "Open to Work" badge.** In `_data/profile.yml`, edit `text` and `detail` (the grey words after it, hidden on phones), or change `show: true` to `show: false`.

**Change a story plate's words.** In `_data/plates.yml`, edit `title`, `years`, `text` and `alt`.
Leave the `layers` alone unless you want to move pictures. If you do, change `x`, `y` or `w` by small amounts (1–3).

## YAML tips (for `.yml` files)

- Indentation matters. Use spaces, never tabs.
- If a line contains a colon `:` in the text, wrap the text in double quotes.
- If the site stops updating after an edit, GitHub shows a red cross next to your commit.
  Open it to see the line with the problem, or undo your last change.

## Preview on your own computer (optional)

Install Ruby, then in this folder run `bundle install` once and `bundle exec jekyll serve`.
Open http://localhost:4000.
