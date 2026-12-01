# Security

This is a static personal website, published from this repository with GitHub Pages. It has no logins,
forms, database or visitor accounts.

## Reporting a problem

If you find a security problem with the site (for example, a way to make it show or run something it
shouldn't), please report it privately: open the **Security** tab of this repository and choose
**Report a vulnerability**. Please don't open a public issue. You'll get a reply within two weeks.

## How the site is protected

- **Editing.** Content is edited in Pages CMS by a small number of people. Every save is a signed-in
  commit on `main`, so each change is recorded and can be undone.
- **Output.** Every editor field is escaped when the site is built. Links are limited to `/`, `#`,
  `https://`, `http://` and `mailto:` addresses, both in the editor and in the templates.
- **Content Security Policy.** Every page carries a policy that only allows the site's own scripts,
  the site's own images, and Google Fonts.
- **Build checks.** `.github/scripts/check_site.py` runs after each build. If a page contains a script,
  frame, form, inline event handler or `javascript:` link that isn't part of the site, or if the home page
  is missing, the new version is not published and the live site stays as it was.
- **Publishing workflow.** `.github/workflows/pages.yml` pins every action to a commit, gives the build
  job read-only access, and only deploys from `main`. Dependabot proposes action updates monthly.

## For the owner

Settings that keep the site safe but live outside this repository (two-factor sign-in, branch rules,
which apps can reach this repository, the Pages CMS collaborator list) are listed in the security review
notes kept with the project. Review the Pages CMS collaborator list and the installed GitHub apps once a
semester.
