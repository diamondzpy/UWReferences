#!/usr/bin/env python3
"""Build LaTeX and Typst notes into PDFs and generate site index metadata."""

from __future__ import annotations

import argparse
import json
import shutil
import subprocess
from dataclasses import dataclass
from datetime import date
from pathlib import Path
import tomllib


@dataclass
class NoteSpec:
    slug: str
    course_dir: Path
    entry: Path
    engine: str
    course_code: str
    course_title: str


def run(cmd: list[str], cwd: Path | None = None) -> None:
    printable = " ".join(cmd)
    print(f"\n$ {printable}")
    subprocess.run(cmd, cwd=cwd, check=True)


def load_metadata(course_dir: Path, slug: str) -> dict:
    meta_file = course_dir / "note.toml"
    if not meta_file.exists():
        fallback_title = slug.replace("-", " ").title()
        return {
            "course_code": fallback_title,
            "course_title": "",
        }

    with meta_file.open("rb") as f:
        raw = tomllib.load(f)

    title = str(raw.get("title", "")).strip()
    default_code = slug.replace("-", " ").title()
    if title and " - " in title:
        left, right = title.split(" - ", 1)
        default_code = left.strip() or default_code
        default_title = right.strip()
    else:
        default_title = title

    return {
        "course_code": str(raw.get("course_code", default_code)).strip(),
        "course_title": str(raw.get("course_title", default_title)).strip(),
    }


def discover_notes(notes_root: Path) -> list[NoteSpec]:
    notes: list[NoteSpec] = []
    if not notes_root.exists():
        return notes

    for course_dir in sorted(p for p in notes_root.iterdir() if p.is_dir()):
        slug = course_dir.name
        tex_entry = course_dir / "main.tex"
        typ_entry = course_dir / "main.typ"

        if tex_entry.exists() and typ_entry.exists():
            raise RuntimeError(
                f"Course '{slug}' has both main.tex and main.typ. Keep one entry file per course."
            )
        if not tex_entry.exists() and not typ_entry.exists():
            raise RuntimeError(
                f"Course '{slug}' is missing main.tex or main.typ."
            )

        engine = "latex" if tex_entry.exists() else "typst"
        entry = tex_entry if tex_entry.exists() else typ_entry

        meta = load_metadata(course_dir, slug)
        notes.append(
            NoteSpec(
                slug=slug,
                course_dir=course_dir,
                entry=entry,
                engine=engine,
                course_code=meta["course_code"],
                course_title=meta["course_title"],
            )
        )

    return notes


def git_last_updated(path: Path) -> str:
    cmd = ["git", "log", "-1", "--format=%cs", "--", str(path)]
    result = subprocess.run(cmd, capture_output=True, text=True)
    if result.returncode == 0:
        value = result.stdout.strip()
        if value:
            return value
    return date.today().isoformat()


def ensure_clean_dir(path: Path) -> None:
    if path.exists():
        shutil.rmtree(path)
    path.mkdir(parents=True, exist_ok=True)


def compile_latex(entry: Path, out_pdf: Path, work_root: Path) -> None:
    work_dir = work_root / entry.parent.name
    ensure_clean_dir(work_dir)

    run(
        [
            "latexmk",
            "-pdf",
            "-interaction=nonstopmode",
            "-halt-on-error",
            "-file-line-error",
            f"-outdir={work_dir}",
            str(entry),
        ]
    )

    generated = work_dir / f"{entry.stem}.pdf"
    if not generated.exists():
        raise RuntimeError(f"Expected LaTeX output not found: {generated}")

    out_pdf.parent.mkdir(parents=True, exist_ok=True)
    shutil.copy2(generated, out_pdf)


def compile_typst(entry: Path, out_pdf: Path) -> None:
    out_pdf.parent.mkdir(parents=True, exist_ok=True)
    run(["typst", "compile", str(entry), str(out_pdf)])


def build_notes(notes_root: Path, public_root: Path, repo: str) -> None:
    notes = discover_notes(notes_root)
    if not notes:
        print("No notes found under notes/. Nothing to compile.")

    build_tmp = Path(".build")
    build_tmp.mkdir(exist_ok=True)

    entries: list[dict] = []

    for note in notes:
        pdf_rel = Path(note.slug) / f"{note.slug}.pdf"
        out_pdf = public_root / pdf_rel
        source_rel = Path("source") / note.slug / note.entry.name
        out_source = public_root / source_rel

        print(f"\nBuilding {note.slug} ({note.engine})")
        if note.engine == "latex":
            compile_latex(note.entry, out_pdf, build_tmp)
        else:
            compile_typst(note.entry, out_pdf)
        out_source.parent.mkdir(parents=True, exist_ok=True)
        shutil.copy2(note.entry, out_source)

        entries.append(
            {
                "slug": note.slug,
                "course_code": note.course_code,
                "course_title": note.course_title,
                "engine": note.engine,
                "pdf_path": str(pdf_rel).replace("\\", "/"),
                "source_file_path": str(source_rel).replace("\\", "/"),
                "source_path": f"notes/{note.slug}",
                "source_url": f"https://github.com/{repo}/tree/main/notes/{note.slug}" if repo else "",
                "last_updated": git_last_updated(note.course_dir),
            }
        )

    index = {
        "generated_at": date.today().isoformat(),
        "note_count": len(entries),
        "notes": entries,
    }

    public_root.mkdir(parents=True, exist_ok=True)
    with (public_root / "index.json").open("w", encoding="utf-8") as f:
        json.dump(index, f, indent=2)
        f.write("\n")



def parse_args() -> argparse.Namespace:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--notes-dir", default="notes")
    parser.add_argument("--public-dir", default="public")
    parser.add_argument("--repo", default="")
    return parser.parse_args()


def main() -> None:
    args = parse_args()
    build_notes(Path(args.notes_dir), Path(args.public_dir), args.repo)


if __name__ == "__main__":
    main()
