#!/usr/bin/env python3
"""Build the course reader from LaTeX and Typst sources."""

import re
import shutil
import tomllib
from html import escape
from pathlib import Path

import pypandoc
from bs4 import BeautifulSoup

ROOT = Path(__file__).resolve().parents[1]
SITE = ROOT / "site"
PUBLIC = ROOT / "public"
MODULES = ROOT / "node_modules"


def group_references(doc, chapters):
    """Group the flat, numbered headings produced by MATH 138's refsection macro."""
    current = None
    for heading in doc.find_all("h1"):
        number, title = re.fullmatch(r"(\d+\.\d+)(.*)", heading.contents[0]).groups()
        chapter = int(number.split(".")[0])
        if chapter != current:
            current = chapter
            group = doc.new_tag("h1")
            group.string = chapters[chapter - 1]
            heading.insert_before(group)
        heading.name = "h2"
        heading["data-reference"] = number
        heading.contents[0].replace_with(title)
        heading.select_one(".nodecor")["class"] = "tag"


def convert(entry, meta):
    source = entry.read_text(encoding="utf-8")
    if entry.suffix == ".tex":
        # These print-only spacing instructions are unsupported inside MathJax arrays.
        source = re.sub(r"\\(?:setlength\{\\arraycolsep\}|renewcommand\{\\arraystretch\})\{[^}]*\}", "", source)
    markup = pypandoc.convert_text(
        source, "html5", format="latex" if entry.suffix == ".tex" else "typst",
        extra_args=["--mathjax", "--wrap=none", "--fail-if-warnings"],
    )
    doc = BeautifulSoup(markup, "html.parser")
    cover = doc.select_one("div.center:first-child")
    if cover and meta["course_code"] in cover.get_text():
        cover.decompose()
    if "chapters" in meta:
        group_references(doc, meta["chapters"])
    for quote in doc.find_all("p", string=re.compile('^".*"$')):
        quote.name = "blockquote"
    for heading in doc.find_all(["h1", "h2", "h3"]):
        heading.name = f"h{int(heading.name[1]) + 1}"
        heading.attrs.pop("id", None)
    if not doc.h2 or not doc.select_one(".math"):
        raise ValueError(f"Expected sections and math in {entry}")
    return doc


def copy_assets():
    assets = PUBLIC / "assets"
    shutil.copytree(SITE / "assets", assets, dirs_exist_ok=True)
    for font in ("inter", "source-serif-4"):
        package = MODULES / "@fontsource-variable" / font
        shutil.copy(package / "files" / f"{font}-latin-wght-normal.woff2", assets)
        shutil.copy(package / "LICENSE", assets / f"{font}-LICENSE.txt")

    mathjax = MODULES / "mathjax"
    vendor = assets / "mathjax"
    vendor.mkdir(exist_ok=True)
    shutil.copy(mathjax / "LICENSE", vendor)
    shutil.copy(mathjax / "es5/tex-chtml.js", vendor)
    for folder in ("output/chtml", "input/tex", "ui", "a11y"):
        shutil.copytree(mathjax / "es5" / folder, vendor / folder, dirs_exist_ok=True)


def main():
    tabs, courses = [], []
    for folder in sorted((ROOT / "notes").iterdir()):
        if not folder.is_dir():
            continue
        entries = [p for p in folder.glob("main.*") if p.suffix in (".tex", ".typ")]
        if len(entries) != 1:
            raise ValueError(f"Expected one main.tex or main.typ in {folder}")
        meta = tomllib.loads((folder / "note.toml").read_text(encoding="utf-8"))
        code, title = escape(meta["course_code"]), escape(meta["course_title"])
        slug = re.sub("[^a-z0-9]", "", code.lower())
        doc = convert(entries[0], meta)
        print(f"{code} · {len(doc.select('h2, h3, h4'))} headings · {len(doc.select('.math'))} formulas")
        tabs.append(f'<a href="#{slug}">{code}</a>')
        courses.append(f"""
          <article id="{slug}" hidden>
            <div class="masthead">
              <div><span>{code}</span><h1>{title}</h1></div>
              <div class="figure" aria-hidden="true"></div>
            </div>
            {doc}
          </article>""")
    if not courses:
        raise ValueError("No courses found")
    template = (SITE / "index.html").read_text(encoding="utf-8")
    page = template.replace("<!-- tabs -->", "\n".join(tabs)).replace("<!-- courses -->", "\n".join(courses))
    copy_assets()
    (PUBLIC / "index.html").write_text(page, encoding="utf-8")


if __name__ == "__main__":
    main()
