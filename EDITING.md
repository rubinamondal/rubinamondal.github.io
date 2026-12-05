# How to edit this website

You don't need to know how to code. Every word, link and picture on the site can be changed in a
content editor, **Pages CMS**, with forms instead of files. Each time you press **Save**, the change goes
straight to the `main` branch on GitHub and the site updates in about a minute.

## Log in (first time)

1. Go to **https://app.pagescms.org** and choose **Sign in with GitHub**.
2. The first time, it asks to install the **Pages CMS** app on GitHub. Choose *Only select repositories*,
   pick `rubinamondal/rubinamondal.github.io`, and install.
3. Open the repository from the list. The branch is `main`.

## What you'll see in the sidebar

| Sidebar | What it changes |
|---|---|
| **Pages** | Every page on the site. Each page is a list of **sections**, top to bottom. |
| **On every page → Profile** | Name, email, current position, the "Open to Work" badge, Google Scholar / ORCID / LinkedIn links, photographer |
| **On every page → Menu** | The menu links, and which ones show in the top bar |
| **On every page → Top bar and footer** | The "Get in touch" button, the footer note and the last line |
| **On every page → Site name and description** | The name in browser tabs, and the text search engines show |
| **Lists and records** | Publications, research themes, education and career, story plates, news, lab directions, talks, service, teaching, grants, journals reviewed for, skills |
| **Media** | All pictures. Upload new ones here or from any picture box. |

## Working with sections

Open a page, for example **Pages → About**. Under **Sections** you'll find each part of the page.

- **Edit** words: click a section to open it.
- **Reorder**: drag a section up or down.
- **Hide for a while**: turn on *Hide this section*. It stays saved but leaves the page.
- **Add**: press **+** under the list and choose a kind of section. *Text* and *Photograph* are free
  sections you can put on any page.
- **Delete**: use the section's menu. (Hiding is safer if you might want it back.)

## Shortcuts you can type

These work in most text boxes, so the same fact is only written once:

| Type | Shows |
|---|---|
| `{now}` | Your current position, from Profile |
| `{based}`, `{languages}`, `{email}` | From Profile |
| `{credit}` | The photographer's name, from Profile |
| `{papers}` | The number of papers in Publications |
| `[words](/about.html)` | A link |
| `*dogs*` | Underlines the word in marigold (the dog colour) |
| `**fish**` | Underlines the word in river blue (the fish colour) |

For a link, a page on this site starts with `/`, such as `/cv.html` or `/about.html#story`.
`mailto:{email}` makes an email link.

## Common tasks

**Add a paper.** *Lists and records → Publications*, press **+**, fill in the boxes, and drag it to the top
(newest first). Put the DOI without `https://doi.org/`. *Research theme* lists it under a theme on the
Research page (`bond`, `shelters`, `feeders` or `fish`).

**Add news.** *Lists and records → News*, add an item and drag it to the top. The home page shows
as many as its section says (3).

**Swap a photo.** Open the section, click the picture and upload a new one. For the sharpest result,
make two copies named `name-1600.webp` and `name-800.webp` (1600 and 800 pixels wide), upload both to
`assets/images/photos`, and pick the `-1600` one. A single JPG also works.
Always fill in *Description of the picture*.

**Add a page.** *Pages → Add a page*. Give it a title and an address such as `/outreach.html`,
add sections, and save. Then add it to *Menu* so people can find it.
Turn off *Published* to keep a page as a draft.

**Change or hide the "Open to Work" badge.** *Profile → The "Open to Work" badge*.

## Rules that keep the site safe

The site checks every save before it goes live. You'll only notice these if you try something unusual:

- **Links** must start with `/`, `#`, `https://`, `http://` or `mailto:`. Anything else (for example a
  link that starts with `javascript:`) is turned into a dead link, and the editor will refuse to save it.
- **Text boxes show exactly what you type.** HTML typed into a box appears as text; it doesn't run.
  Use the shortcuts above for links and underlines.
- **Uploads are photos only**: `.webp`, `.jpg`, `.jpeg` or `.png`.
- **The email in Profile** must be one plain address, such as `name@example.com`.
- The editor's **Configuration** screen is switched off on purpose. Settings live in `.pages.yml` and
  `_config.yml`, which only the site owner changes, on GitHub.

If a save would publish something unsafe, or the home page goes missing, the build stops and **the live
site stays as it was**. Nothing broken is ever published.

## If something goes wrong

Every save is a commit on GitHub, so nothing is ever lost.

**See what changed.** On github.com, open the repository and click **Commits**. Each save is named after
the file and the editor who made it. Open one and GitHub shows exactly what changed.

**A red cross next to a commit** means the site didn't build or a safety check stopped it, and the live
site is still the previous version. Open **Actions**, click the red run, and the step *Check the built site*
or *Build* says which page and what's wrong. Fix it in the editor and save again.

**Undo a change.** Either:

1. In the editor, put the old words back and save. This is easiest for small changes.
2. On github.com, open the commit, copy the old text from the left-hand side, and paste it back in the
   editor. For bigger mix-ups, ask whoever helps with the site to run `git revert <commit>` and push.

**Publish again by hand.** *Actions → Publish the site → Run workflow → Run workflow*. This rebuilds the site
from `main`.

**If you think someone else has been editing**, or you see a change you didn't make: sign out of Pages CMS
everywhere, change your GitHub password, check *Settings → Password and authentication* for unknown
sessions, undo the change, and see `SECURITY.md`.

## For the curious: where things live in the code

| Folder or file | What it holds |
|---|---|
| `pages/` | One file per page: its title, address and list of sections |
| `_data/` | The lists and records, and Profile |
| `_includes/blocks/` | How each kind of section is drawn, one file per kind |
| `.pages.yml` | The editor's settings: which boxes it shows for each file |
| `assets/css/tokens.css` | Colours and fonts |

You can still edit any of these on github.com with the pencil icon. Note that the editor rewrites a
file when it saves it, so comments (lines starting with `#`) inside `_data/` files may disappear.
That's expected.

## Preview on your own computer (optional)

Install Ruby, then in this folder run `bundle install` once and `bundle exec jekyll serve`.
Open http://localhost:4000.
