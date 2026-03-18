# Cheatsheets

Print-ready reference cards for pinning on the bulletin board. Generated from YAML, printed from the browser.

## Install

```bash
git clone https://github.com/Curtisflo/cheatsheets.git ~/Developer/cheatsheets
cd ~/Developer/cheatsheets
bash install.sh
```

Requires Python 3 and pip. PyYAML is installed automatically if missing.

## Usage

```
cheatsheet terminal        # generate + open in browser
cheatsheet --list          # see all sheets
cheatsheet new git         # scaffold a new sheet
cheatsheet --help          # full schema reference
```

Print at **100% scale, no margins**. The dashed borders are cut lines.

## Purpose

Physical reference cards for things looked up repeatedly — faster to glance at on the wall than to search for. One A4 page per topic, cut into cards (typically 2 per page in `2x1` layout).

## Adding a sheet

```bash
cheatsheet new mysheet     # creates ~/Developer/cheatsheets/mysheet.yaml
# edit the YAML
cheatsheet mysheet         # generate + preview
```

## Content notes

- `font_size: 8` at `2x1` layout is the density sweet spot — `terminal.yaml` is a good benchmark
- Cards clip silently if overfull — keep rows conservative
- Multi-page sheets are not supported; one YAML = one printed page
- `note:` rows span the full width (no cmd column) — good for caveats between commands

## Sheets

| File | Contents |
|------|---------|
| `terminal.yaml` | Shell shortcuts, navigation, pipes, macOS utils |
