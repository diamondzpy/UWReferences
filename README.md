# UW References

A static, searchable reader for LaTeX and Typst course notes. Python uses Pandoc to produce HTML. MathJax typesets each course when its tab opens.

## Local preview

Use Python 3.11 or newer and Node.js with npm.

```sh
python3 -m venv .build/venv
source .build/venv/bin/activate
python -m pip install -r requirements.txt
npm ci --ignore-scripts
python scripts/build_notes.py
python -m http.server 8030 --bind 127.0.0.1 --directory public
```

Open [the reader](http://127.0.0.1:8030/). Rebuild after editing the notes or viewer. The generated site includes its fonts and MathJax.

## Course sources

Each folder in `notes/` contains one `main.tex` or `main.typ` and a `note.toml` with `course_code` and `course_title`. Use sections and subsections for the contents panel. MATH 138 also supplies chapter titles for its numbered `\refsection` entries.

GitHub Actions builds and deploys `public/` to Pages on pushes to `main` or manual runs.
