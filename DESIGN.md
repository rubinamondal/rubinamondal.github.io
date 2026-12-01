---
name: Rubina Mondal
description: The academic website of a behavioural ecologist who studies India's free-ranging dogs, after a Ph.D. on stream fish
colors:
  riverstone-paper: "#ECEEE6"
  riverstone-paper-2: "#E1E5DA"
  pond-ink: "#15201C"
  pond-ink-2: "#55615A"
  marigold: "#D58219"
  marigold-ink: "#8E5307"
  stream-blue: "#1E6878"
  night-paper: "#0F1715"
  night-paper-2: "#16211E"
  night-ink: "#E4E8DD"
  night-ink-2: "#9AA69E"
  night-marigold: "#F0A33C"
  night-stream: "#6DB8C6"
  plate-cream: "#F0ECE0"
  plate-ochre: "#D58E30"
  plate-sage: "#AAB68C"
  plate-rose: "#CC9684"
  plate-tissue: "#96BEC5"
  plate-charcoal: "#343835"
  plate-ink: "#1D2622"
typography:
  display:
    fontFamily: "Newsreader, Iowan Old Style, Palatino Linotype, Georgia, serif"
    fontSize: "clamp(4.2rem, 2.4rem + 7vw, 9.5rem)"
    fontWeight: 300
    lineHeight: 0.9
    letterSpacing: "-0.045em"
  headline:
    fontFamily: "Newsreader, Iowan Old Style, Palatino Linotype, Georgia, serif"
    fontSize: "clamp(2.2rem, 1.6rem + 2.6vw, 3.8rem)"
    fontWeight: 300
    lineHeight: 1.05
    letterSpacing: "-0.03em"
  title:
    fontFamily: "Newsreader, Iowan Old Style, Palatino Linotype, Georgia, serif"
    fontSize: "clamp(1.6rem, 1.3rem + 1.3vw, 2.4rem)"
    fontWeight: 300
    lineHeight: 1.15
    letterSpacing: "-0.015em"
  lede:
    fontFamily: "Newsreader, Iowan Old Style, Palatino Linotype, Georgia, serif"
    fontSize: "clamp(1.2rem, 1.1rem + 0.45vw, 1.45rem)"
    fontWeight: 400
    lineHeight: 1.45
  body:
    fontFamily: "Geist, Helvetica Neue, Arial, system-ui, sans-serif"
    fontSize: "clamp(1rem, 0.97rem + 0.15vw, 1.08rem)"
    fontWeight: 400
    lineHeight: 1.6
  label:
    fontFamily: "Geist Mono, ui-monospace, SF Mono, Menlo, Consolas, monospace"
    fontSize: "0.75rem"
    fontWeight: 400
    lineHeight: 1.4
    letterSpacing: "0.01em"
  small:
    fontFamily: "Geist, Helvetica Neue, Arial, system-ui, sans-serif"
    fontSize: "0.875rem"
    fontWeight: 400
    lineHeight: 1.5
rounded:
  photo: "3px"
  tag: "4px"
  toast: "8px"
  portrait-arch: "220px 220px 4px 4px"
  pill: "999px"
spacing:
  xs: "4px"
  sm: "8px"
  md: "16px"
  lg: "24px"
  xl: "32px"
  2xl: "48px"
  3xl: "64px"
  section: "clamp(88px, 11vw, 150px)"
components:
  button-solid:
    backgroundColor: "{colors.pond-ink}"
    textColor: "{colors.riverstone-paper}"
    rounded: "{rounded.pill}"
    padding: "12px 20px"
  button-solid-hover:
    backgroundColor: "{colors.marigold}"
    textColor: "{colors.pond-ink}"
  button-outline:
    backgroundColor: "transparent"
    textColor: "{colors.pond-ink}"
    rounded: "{rounded.pill}"
    padding: "12px 20px"
  button-outline-hover:
    backgroundColor: "{colors.marigold}"
    textColor: "{colors.pond-ink}"
  nav-link:
    textColor: "{colors.pond-ink-2}"
    rounded: "{rounded.pill}"
    padding: "8px 12px"
  nav-link-hover:
    backgroundColor: "{colors.riverstone-paper-2}"
    textColor: "{colors.pond-ink}"
  tag:
    textColor: "{colors.pond-ink-2}"
    typography: "{typography.label}"
    rounded: "{rounded.tag}"
    padding: "4px 8px"
  filter:
    textColor: "{colors.pond-ink-2}"
    rounded: "{rounded.pill}"
    padding: "8px 16px"
  filter-active:
    backgroundColor: "{colors.pond-ink}"
    textColor: "{colors.riverstone-paper}"
  plate-label:
    backgroundColor: "#F7F5EE"
    textColor: "{colors.plate-ink}"
    typography: "{typography.label}"
---

# Design System: Rubina Mondal

## Overview

**Creative North Star: "The Field Notebook"**

The site reads like a field ecologist's notebook carried from stream banks to Kolkata streets. The pages are on Riverstone Paper and written in Pond Ink, with a calm, left-weighted editorial column. A large light serif carries the voice. A mono hand keeps the field notes: dates, years and captions. Colour is rare and always means something. Marigold belongs to the dogs and the streets, and Stream Blue to the fish and the streams.

The richness is spent in two places only. One is the one-line drawing on Home, a single ink stroke that runs from a stream with fish to a street with a resting dog. The other is the Field Plates, torn-paper collages of black-and-white photographs, paper suns and drawn fish that tell her path on About. Everything around them stays quiet, so the chrome never competes with the work.

The look is restrained enough for a hiring committee, and warm enough to feel like a person. It rejects gradients, glows, uppercase tracked labels, italic emphasis words and looping or parallax motion. Those rules were confirmed in the unslop pass of 20 Nov 2026.

**Key Characteristics:**
- Riverstone Paper ground, Pond Ink text, and two meaningful accents: Marigold for dogs and Stream Blue for fish
- Newsreader Light for display, Geist for reading, and Geist Mono for field notes
- Flat pages with depth only in the collages
- One signature: the marigold full stop
- Paper collage as the expressive register, used on About and once on Home

## Colors

A cool, grey-green paper palette with one warm and one cool accent, each tied to a chapter of her research.

### Primary
- **Marigold** (marigold): the dogs and the streets. It's used for the full stop after her name, the dog's collar in the drawing, the paw-print scroll trail, button hovers, the focus ring, and chapter numerals on dog chapters. It's decorative only, never small text on paper.
- **Marigold Ink** (marigold-ink): Marigold darkened to pass contrast. It's used when marigold has to be text, like the "Streets, 2021–now" caption, highlighted words in a lede, and chapter III's numeral.

### Secondary
- **Stream Blue** (stream-blue): the fish and the streams. It's used for the fish in the drawing, the "Streams" caption, fish glyphs, fish-chapter numerals, the publication count on Home and the "copied" state.

### Neutral
- **Riverstone Paper** (riverstone-paper): the page background, a pale grey-green like a dry stream stone.
- **Riverstone Paper, shaded** (riverstone-paper-2): hover panels, doorway hover, nav hover.
- **Pond Ink** (pond-ink): headings, body text, solid buttons, the top rules of lists and sections.
- **Pond Ink, faded** (pond-ink-2): secondary text, meta, captions, nav links at rest.
- **Hairline:** Pond Ink at 15% opacity (`rgba(21,32,28,.15)`) for dividers and quiet borders.
- **Night set** (night-paper, night-paper-2, night-ink, night-ink-2, night-marigold, night-stream): the same roles for dark mode. In dark mode Marigold Ink and Marigold are the same brighter orange.

### Field Plate papers
Used **only inside the collages**: Plate Cream, Plate Ochre, Plate Sage, Plate Rose, Plate Tissue, Plate Charcoal and Plate Ink. They're the colours of torn paper, never of the interface.

### Named Rules
**The Two Threads Rule.** Marigold means dogs and streets, and Stream Blue means fish and streams. Never use either for decoration that has no thread.

**The Plate Papers Stay on the Plate Rule.** Collage colours never leave the Field Plates. The interface uses only the neutral ramp and the two thread colours.

## Typography

**Display Font:** Newsreader (with Iowan Old Style, Palatino, Georgia)
**Body Font:** Geist (with Helvetica Neue, Arial, system-ui)
**Label/Mono Font:** Geist Mono (with SF Mono, Menlo, Consolas)

**Character:** a literary, light serif for her voice beside a precise grotesque and a mono for the field notes. It feels like a journal page with typed specimen labels.

### Hierarchy
- **Display** (300, clamp 4.2–9.5rem, line-height 0.9): her name on Home and the "Let's talk" heading on Contact only. The surname is set in italic and ends with the marigold full stop. That's the one italic in the interface.
- **Headline** (300, clamp 2.2–3.8rem, line-height 1.05): page titles and section headings.
- **Title** (300, clamp 1.6–2.4rem, line-height 1.15): doorway titles, research theme names, the street quote, the Lab lede.
- **Lede** (Newsreader 400, clamp 1.2–1.45rem, line-height 1.45, at most 36–46ch): intro paragraphs and paper titles.
- **Body** (Geist 400, about 16–17px, line-height 1.6, at most 52–64ch): everything you read.
- **Label** (Geist Mono 400, 12px, letter-spacing 0.01em, sentence case): kickers, dates, years, captions and field notes.

### Named Rules
**The Sentence Case Rule.** Labels are written as sentences ("The lab I'm building", "Now", "Under review"). There are no uppercase tracked labels in the interface. The only uppercase is the typed labels inside the collages, which are part of the artwork.

**The One Italic Rule.** Italic belongs to her surname, the plate numerals, and the conventions of citations (journal and thesis titles). Never italicise one word of a heading for emphasis.

**The Two Small Sizes Rule.** Below body text there are only two sizes: `--t-sm` (0.875rem) for secondary text, buttons, navigation and captions, and `--t-xs` (0.75rem) for mono labels, dates and counts. No in-between sizes (council pass, 21 Nov 2026).

**The Light Voice Rule.** Display and headings stay at weight 300. Hierarchy comes from size and colour, never from bold.

## Layout

The container is 1240px wide, with 16px side gutters at minimum (safe-area aware). Sections are spaced generously (clamp 88–150px). Spacing inside a component sits on a 4px grid: 4, 8, 12, 16, 20 and 24.

Layouts are asymmetric editorial splits. Section heads use a narrow 220px label column beside a wide heading. Research themes alternate photo and text, and the plates alternate sides down the About story. Home is composed as hero name and lede, then the one-line drawing, then the street collage with a quote, then three doorways, then the story teaser with news.

Breakpoints are 1020px (toolkit goes to 2 columns), 860px (every split stacks, and the nav collapses into a Menu button and a full-screen ink sheet), 640px (publication rows tighten and the drawing crops) and 480px.

## Elevation & Depth

The interface is flat. Depth comes from tone (Riverstone Paper to its shaded step), hairlines, and a sticky header that blurs the page behind it and gains a hairline once you scroll. Real shadows exist only in the paper world: the collage layers, photo frames, tape, and the cut-out dogs that rest on lines. They're soft, warm, close-set drop shadows, like paper lying on paper.

### Shadow Vocabulary
- **Paper lift** (`drop-shadow(0 1px 1.2px rgba(30,25,15,.22))`): torn paper layers in a plate.
- **Photo on paper** (`drop-shadow(0 8px 7px rgba(20,18,12,.28))`): black-and-white photographs and cut-outs on a plate.
- **Framed print** (`box-shadow: 0 1px 1px rgba(20,18,12,.18), 0 10px 18px -10px rgba(20,18,12,.35)`): a photo in a deckled frame.
- **Resting dog** (`drop-shadow(0 8px 6px var(--shadow))`): a cut-out dog lying on a line in the page.

### Named Rules
**The Prints on a Table Rule.** Only paper casts a shadow. Buttons, cards, menus and panels never do.

**The Plates Stay Light Rule.** In dark mode the collages aren't recoloured. They stay light, like prints hanging on a dark wall.

## Shapes

The language is soft but not bubbly. Photographs have barely rounded corners (3px). The portrait on About sits in a tall arch (220px top radius, 4px bottom). Interactive controls are full pills: buttons, nav links, filters, the "Open to Work" badge and the Calm mode switch. Quiet information is square-ish: keyword tags (4px) and the toast (8px). Collage paper has torn, deckled edges with a white fibrous core, and never clean geometry.

## Components

### Buttons
Quiet ink pills that warm to marigold on hover.
- **Shape:** full pill (999px).
- **Solid:** Pond Ink fill with paper-coloured text, 12px by 20px padding, Geist 500 at 0.92rem.
- **Outline:** transparent with a 1px Pond Ink border.
- **Hover / Focus:** both turn Marigold with Pond Ink text, a background and colour change over 300ms. Focus shows a 2px marigold outline with a 3px offset.
- **Use:** one solid and one outline at most per group ("See the research", "Read her story").

### Chips (keyword tags and filters)
- **Keyword tags:** Geist Mono 12px in Pond Ink faded, with a 1px hairline border, 4px radius and 4px by 8px padding. They're quiet labels, with no fill.
- **Publication filters:** pills with a hairline border and faded text. The active filter is Pond Ink with paper text. Each carries a dog or fish glyph and a count.

### Cards / Containers
There are no boxed cards. Content groups are divided by a Pond Ink top rule (doorways, values, lab directions, lists) and hairlines between rows. Doorways shade to Riverstone Paper on hover. Padding is 24–32px in doorways, and list rows use 12px vertical padding.

### Navigation
- **Desktop:** the wordmark (dog-head mark, then "Rubina Mondal" in Geist 500, then "Ph.D." in mono), then text links in faded ink, then a solid "Get in touch" pill. Hover shades the link pill.
- **Current page:** the link turns Pond Ink and gains the marigold full stop.
- **Phone:** a "Menu" pill opens a full-screen Pond Ink sheet with large Newsreader links. The current page carries the full stop.
- **Scroll progress:** marigold paw prints appear just inside the bottom of the header, one every 40px, one at a time.

### The One-Line Drawing (signature)
A single ink stroke in an SVG (1100×250) runs from a rippling stream with Stream Blue fish, up a reed bank, onto a street with a feeder's bowl, a marigold and a resting pariah dog with a marigold collar. The dog's eye follows the pointer and blinks, and its tail wags on click. It draws itself in on load, and stops for Calm mode and reduced motion.

### Field Plates (signature)
A 4:5 paper card holds absolutely positioned layers, set in `_data/plates.yml` by x, y, width, rotation and depth: torn paper strips, black-and-white photos with grain, drawn fish SVGs, hand marks (mesh, dashes, tallies), a cloud mask, tape, and a typed label. The layers are laid down one by one as the plate scrolls into view. Each plate is one figure with one alt text.

### Peekers (signature)
A marigold paper poster with two flat dark dogs peeking from the bottom edges. It links onwards from About and the 404 page. On hover the dogs rise 10px and the title warms to Marigold Ink.

## Do's and Don'ts

### Do:
- **Do** keep Marigold for dogs and streets and Stream Blue for fish and streams.
- **Do** spend colour and texture only in the drawing, the Field Plates and the street collage.
- **Do** use Geist Mono in sentence case for dates, years and captions.
- **Do** keep headings at Newsreader 300 and build hierarchy from size.
- **Do** keep spacing on the 4px grid (4, 8, 12, 16, 20, 24) inside components.
- **Do** keep the marigold full stop for her name and the current page only.
- **Do** keep paw prints sparse and away from text.
- **Do** keep every motion stoppable through Calm mode and reduced motion.

### Don't:
- **Don't** use gradients, glows, gradient text or coloured shadows.
- **Don't** use uppercase letter-spaced labels outside the collages.
- **Don't** italicise one word of a heading for emphasis.
- **Don't** add looping motion, pulsing dots, flickering grain or pointer parallax.
- **Don't** use fish as interface markers (such as the scroll-progress marker).
- **Don't** put shadows on buttons, cards, menus or panels.
- **Don't** let collage paper colours into the interface, or recolour the plates in dark mode.
