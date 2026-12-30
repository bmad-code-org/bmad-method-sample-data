"""Build the shareable directory from the Markdown profiles."""

import argparse
import hashlib
import re
from html import escape
from pathlib import Path

root = Path(__file__).resolve().parent


def inline(text, group=""):
    """Turn directory links into destinations inside this HTML file."""

    def local_link(match):
        name, path = match.groups()
        target = Path(path)
        anchor = target.parent.name if target.name == "README.md" else f"{group}/{target.stem}"
        return f'<a href="#{anchor}">{name}</a>'

    text = re.sub(r"\[([^\]]+)\]\(([^)]+\.md)\)", local_link, escape(text))
    return re.sub(r"\*\*(.+?)\*\*", r"<strong>\1</strong>", text)


def table(block, group=""):
    headings, _, *rows = [line.strip("|").strip().split(" | ") for line in block.splitlines()]
    header = "".join(f'<th scope="col">{escape(title)}</th>' for title in headings)
    output = [f"<table><thead><tr>{header}</tr></thead><tbody>"]
    for row in rows:
        if len(row) != len(headings):
            raise ValueError(f"Unexpected columns for {group} in {row}")
        cells = "".join(
            f'<td data-label="{escape(key)}">{inline(value, group)}</td>'
            for key, value in zip(headings, row)
        )
        output.append(f"<tr>{cells}</tr>")
    return "\n".join(output + ["</tbody></table>"])


def notes(blocks, group):
    for block in blocks:
        if block.startswith("|"):
            yield table(block, group)
        elif block.startswith("```text"):
            chart = "\n".join(block.splitlines()[1:-1])
            yield f'<pre>{escape(chart)}</pre>'
        elif block.startswith("##"):
            yield f"<h3>{escape(block.lstrip('# '))}</h3>"
        else:
            yield f"<p>{inline(block, group)}</p>"


def facts(text):
    items = re.findall(r"^\*\*(.+?)\.\*\* (.+)$", text, re.M)
    return '<dl class="facts">' + "".join(
        f"<dt>{escape(key)}</dt><dd>{escape(value)}</dd>" for key, value in items
    ) + "</dl>"


def profile(source, group):
    bio, experience = source.read_text(encoding="utf-8").split("## Starting experience")
    name, job, *paragraphs = bio.strip().split("\n\n")
    role = job.rsplit(" · [", 1)[0].replace("**", "")
    yield f'<section class="record" id="{group}/{source.stem}">'
    yield f'<h3>{escape(name.removeprefix("# "))}</h3>'
    yield f'<p class="detail-role">{escape(role)}</p>'
    yield '<div class="bio">' + "".join(f"<p>{escape(p)}</p>" for p in paragraphs) + "</div>"
    yield f'<div class="experience"><h4>Starting experience</h4>{facts(experience)}</div>'
    yield "</section>"


def collection(group, roster):
    folder = root / group
    title, _, about, *blocks = (folder / "README.md").read_text(encoding="utf-8").strip().split("\n\n")
    yield f'<section id="{group}"><h2>{escape(title.removeprefix("# "))}</h2>'
    yield f'<p class="about">{escape(about)}</p>'
    people = folder / "personas"
    if people.is_dir():
        focus = blocks.pop(0).removeprefix("**Current focus.** ")
        start, end = blocks.index("## How they work"), blocks.index("## Org chart")
        work = facts("\n".join(blocks[start + 1:end]))
        del blocks[start:end]
        yield f'<h3>Current focus</h3><p class="focus-text">{escape(focus)}</p>'
        yield f'<div class="working"><h3>How they work</h3>{work}</div>'
    else:
        people = folder
        yield f'<p class="focus-text">{escape(blocks.pop())}</p>'
    yield '<div class="notes">'
    yield from notes(blocks, group)
    yield "</div>"
    if sorted(roster) != sorted(p.stem for p in people.glob("*.md") if p.name != "README.md"):
        raise ValueError(f"Place each {group} profile once in its section in index.html")
    for slug in roster:
        yield from profile(people / f"{slug}.md", group)
    yield "</section>"


def overview(rosters):
    readme = (root / "README.md").read_text(encoding="utf-8")
    rows = re.findall(r"^\| \[([^]]+)\]\(([^/]+)/README\.md\) \| (\d+) \| (.+?) \|$", readme, re.M)
    if [row[1] for row in rows] != list(rosters):
        raise ValueError("Match the groups in companies/README.md to the charts in index.html")
    for name, key, count, focus in rows:
        if int(count) != len(rosters[key]):
            raise ValueError(f"Update the {key} profile count in companies/README.md")
        yield (
            f'<a class="entry" href="#{key}"><span><strong>{escape(name)}</strong>'
            f'<span>{escape(focus)}</span></span><small>{count} profiles</small></a>'
        )


def replace_block(page, opening, closing, lines):
    before, start, tail = page.partition(opening)
    _, end, after = tail.partition(closing)
    if not start or not end:
        raise ValueError(f"Missing {opening} block in index.html")
    return before + start + "\n" + "\n".join(lines) + "\n" + end + after


def render(page):
    charts = re.findall(r'<article [^>]*data-company="([^"]+)"[^>]*>(.*?)</article>', page, re.S)
    if sorted(key for key, _ in charts) != sorted(p.parent.name for p in root.glob("*/README.md")):
        raise ValueError("Give each folder exactly one section in index.html")
    rosters = {
        key: [slug for group in re.findall(r'data-ids="([^"]+)"', chart) for slug in group.split()]
        for key, chart in charts
    }
    count = sum(map(len, rosters.values()))
    page = re.sub(r'id="profile-count">[^<]*', f'id="profile-count">{count} profiles', page)
    page = replace_block(page, '<div id="collections">', '</div>', overview(rosters))
    records = (line for key, roster in rosters.items() for line in collection(key, roster))
    page = replace_block(page, '<main id="directory" class="wrap">', '</main>', records)
    ids = set(re.findall(r' id="([^"]+)"', page))
    if missing := set(re.findall(r'href="#([^"]+)"', page)) - ids:
        raise ValueError(f"Missing destinations in the directory: {sorted(missing)}")
    # The edition identifies the complete HTML, including layout edits, without hashing itself.
    blank, matches = re.subn(r'<span id="edition">[^<]*</span>', '<span id="edition"></span>', page)
    if matches != 1:
        raise ValueError("Expected a single edition code in index.html")
    edition = hashlib.sha256(blank.encode("utf-8")).hexdigest()[:10]
    return blank.replace('<span id="edition"></span>', f'<span id="edition">{edition}</span>')


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--check", action="store_true", help="Report a stale directory without writing")
    args = parser.parse_args()
    directory = root / "index.html"
    page = directory.read_text(encoding="utf-8")
    updated = render(page)
    if updated != page:
        if args.check:
            raise SystemExit("Directory is out of date. Run python3 companies/refresh.py")
        directory.write_text(updated, encoding="utf-8")
