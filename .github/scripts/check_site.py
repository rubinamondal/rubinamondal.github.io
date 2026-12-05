#!/usr/bin/env python3
"""Safety checks run after every build, before anything is published.

If a check fails, the new version is not published and the site stays as it was.
The Actions log says which file and which rule, so the edit can be fixed or undone.

Usage: python3 .github/scripts/check_site.py <built-site-folder> <repo-folder>
"""
from html.parser import HTMLParser
import pathlib
import re
import sys

site = pathlib.Path(sys.argv[1] if len(sys.argv) > 1 else "_site")
repo = pathlib.Path(sys.argv[2] if len(sys.argv) > 2 else ".")
problems = []


def fail(path, rule, snippet=""):
    snippet = re.sub(r"\s+", " ", snippet)[:160]
    problems.append(f"{path}: {rule}" + (f"  [{snippet}]" if snippet else ""))


# 1. The pages that must exist.
for must in ["index.html", "404.html"]:
    if not (site / must).is_file():
        fail(must, "missing: the home page or the not-found page was not built")

# 2. Two pages must never claim the same address.
seen = {}
for md in sorted((repo / "pages").glob("*.md")):
    m = re.search(r"^permalink:\s*['\"]?([^'\"\s]+)", md.read_text(encoding="utf-8"), re.M)
    if m:
        if m.group(1) in seen:
            fail(md, f"uses the address {m.group(1)}, already used by {seen[m.group(1)]}")
        seen[m.group(1)] = md.name

# 3. Rules for every built HTML page.
# Tags and attributes are read with a real HTML parser, so text that merely looks
# like code (for example an escaped &quot;onload=) is not mistaken for code.
ALLOWED_SCRIPT = re.compile(r'<script(?:\s+src="/assets/js/[a-z0-9-]+\.js"\s+defer|\s+type="application/ld\+json")\s*>', re.I)
BANNED_TAGS = {"iframe", "frame", "object", "embed", "applet", "form", "base"}
URL_ATTRS = {"href", "src", "action", "formaction", "srcset", "poster", "xlink:href", "data"}
CODE_URL = re.compile(r"^(?:javascript|vbscript|data):", re.I)


class Page(HTMLParser):
    def __init__(self, rel):
        super().__init__(convert_charrefs=True)
        self.rel = rel

    def handle_starttag(self, tag, attrs):
        shown = self.get_starttag_text() or tag
        if tag in BANNED_TAGS:
            fail(self.rel, "embedded frame, object, form or base tag", shown)
        if tag == "script" and not ALLOWED_SCRIPT.fullmatch(shown):
            fail(self.rel, "script that is not one of the site's own files", shown)
        for name, value in attrs:
            value = value or ""
            if name.startswith("on"):
                fail(self.rel, "inline event handler (onclick=, onerror=...)", shown)
            if name in URL_ATTRS:
                bare = re.sub(r"[\x00-\x20]", "", value)
                if CODE_URL.match(bare):
                    fail(self.rel, "link or source that runs code (javascript:, data:)", shown)
                if re.match(r"^/https?:", bare, re.I):
                    fail(self.rel, "broken address: check baseurl in _config.yml", shown)
            if tag == "meta" and name == "http-equiv" and value.strip().lower() == "refresh":
                fail(self.rel, "automatic redirect", shown)

    handle_startendtag = handle_starttag


for page in sorted(site.rglob("*.html")):
    text = page.read_text(encoding="utf-8", errors="replace")
    rel = page.relative_to(site)
    Page(rel).feed(text)
    if 'http-equiv="Content-Security-Policy"' not in text:
        fail(rel, "the security policy line is missing from <head>")

# 4. Drawings (SVG) must not carry scripts or links.
for svg in sorted(site.rglob("*.svg")):
    text = svg.read_text(encoding="utf-8", errors="replace")
    m = re.search(r"<script|<foreignObject|\son[a-z]+\s*=|javascript:|<a\b|xlink:href\s*=\s*[\"']?https?:", text, re.I)
    if m:
        fail(svg.relative_to(site), "drawing contains script or a link", text[max(0, m.start() - 30): m.end() + 30])

if problems:
    print("Site checks FAILED. Nothing was published; the live site is unchanged.\n")
    print("\n".join(problems))
    sys.exit(1)
print(f"Site checks passed: {len(list(site.rglob('*.html')))} pages, {len(list(site.rglob('*.svg')))} drawings.")
