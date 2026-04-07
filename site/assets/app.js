function setText(id, value) {
  const el = document.getElementById(id);
  if (el) {
    el.textContent = value;
  }
}

function escapeHtml(text) {
  return text
    .replace(/&/g, "&amp;")
    .replace(/</g, "&lt;")
    .replace(/>/g, "&gt;");
}

function normalizeMath(line) {
  return line.replace(/\$(.+?)\$/g, "\\($1\\)");
}

function latexToHtml(src) {
  const bodyMatch = src.match(/\\begin\{document\}([\s\S]*?)\\end\{document\}/m);
  let body = bodyMatch ? bodyMatch[1] : src;

  body = body
    .replace(/^\s*%.*$/gm, "")
    .replace(/\\maketitle/g, "")
    .replace(/\\title\{[^}]*\}/g, "")
    .replace(/\\author\{[^}]*\}/g, "")
    .replace(/\\date\{[^}]*\}/g, "")
    .trim();

  const lines = body.split(/\r?\n/);
  const out = [];
  let inList = false;

  for (const raw of lines) {
    const line = raw.trim();
    if (!line) {
      if (inList) {
        out.push("</ul>");
        inList = false;
      }
      continue;
    }

    if (line.startsWith("\\begin{itemize}")) {
      if (!inList) {
        out.push("<ul>");
        inList = true;
      }
      continue;
    }

    if (line.startsWith("\\end{itemize}")) {
      if (inList) {
        out.push("</ul>");
        inList = false;
      }
      continue;
    }

    const section = line.match(/^\\section\*?\{(.+)\}$/);
    if (section) {
      if (inList) {
        out.push("</ul>");
        inList = false;
      }
      out.push(`<h3>${escapeHtml(section[1])}</h3>`);
      continue;
    }

    const subsection = line.match(/^\\subsection\*?\{(.+)\}$/);
    if (subsection) {
      if (inList) {
        out.push("</ul>");
        inList = false;
      }
      out.push(`<h4>${escapeHtml(subsection[1])}</h4>`);
      continue;
    }

    const item = line.match(/^\\item\s*(.*)$/);
    if (item) {
      if (!inList) {
        out.push("<ul>");
        inList = true;
      }
      out.push(`<li>${normalizeMath(escapeHtml(item[1]))}</li>`);
      continue;
    }

    let converted = line
      .replace(/\\textbf\{([^}]+)\}/g, "<strong>$1</strong>")
      .replace(/\\textit\{([^}]+)\}/g, "<em>$1</em>")
      .replace(/\\\\/g, "<br>")
      .replace(/\\\[/g, "\\[")
      .replace(/\\\]/g, "\\]");

    out.push(`<p>${normalizeMath(escapeHtml(converted)).replace(/&lt;(\/?.+?)&gt;/g, "<$1>")}</p>`);
  }

  if (inList) {
    out.push("</ul>");
  }

  return out.join("\n");
}

function typstToHtml(src) {
  const lines = src.split(/\r?\n/);
  const out = [];
  let inList = false;

  for (const raw of lines) {
    const line = raw.trim();
    if (!line) {
      if (inList) {
        out.push("</ul>");
        inList = false;
      }
      continue;
    }

    if (line.startsWith("#")) {
      continue;
    }

    if (/^===\s+/.test(line)) {
      if (inList) {
        out.push("</ul>");
        inList = false;
      }
      out.push(`<h4>${escapeHtml(line.replace(/^===\s+/, ""))}</h4>`);
      continue;
    }

    if (/^==\s+/.test(line)) {
      if (inList) {
        out.push("</ul>");
        inList = false;
      }
      out.push(`<h3>${escapeHtml(line.replace(/^==\s+/, ""))}</h3>`);
      continue;
    }

    if (/^=\s+/.test(line)) {
      if (inList) {
        out.push("</ul>");
        inList = false;
      }
      out.push(`<h2>${escapeHtml(line.replace(/^=\s+/, ""))}</h2>`);
      continue;
    }

    if (/^-\s+/.test(line)) {
      if (!inList) {
        out.push("<ul>");
        inList = true;
      }
      out.push(`<li>${normalizeMath(escapeHtml(line.replace(/^-\s+/, "")))}</li>`);
      continue;
    }

    out.push(`<p>${normalizeMath(escapeHtml(line))}</p>`);
  }

  if (inList) {
    out.push("</ul>");
  }

  return out.join("\n");
}

async function renderWebView(note) {
  const noteHtml = document.getElementById("note-html");

  try {
    const response = await fetch(note.source_file_path, { cache: "no-store" });
    if (!response.ok) {
      throw new Error(`Failed to fetch ${note.source_file_path}`);
    }

    const source = await response.text();
    noteHtml.innerHTML = note.engine === "latex" ? latexToHtml(source) : typstToHtml(source);

    if (window.MathJax && window.MathJax.typesetPromise) {
      window.MathJax.typesetPromise([noteHtml]).catch((err) => console.error(err));
    }
  } catch (error) {
    noteHtml.innerHTML = "<p>Unable to render note source in web view. Use PDF View instead.</p>";
    console.error(error);
  }
}

function showMode(mode, note) {
  const webBtn = document.getElementById("web-btn");
  const pdfBtn = document.getElementById("pdf-btn");
  const noteHtml = document.getElementById("note-html");
  const pdfWrap = document.getElementById("pdf-wrap");
  const pdfFrame = document.getElementById("pdf-frame");

  if (mode === "pdf") {
    pdfFrame.src = `${note.pdf_path}#view=FitH`;
    noteHtml.classList.add("hidden");
    pdfWrap.classList.remove("hidden");
    webBtn.classList.remove("primary");
    pdfBtn.classList.add("primary");
    return;
  }

  pdfFrame.src = "";
  pdfWrap.classList.add("hidden");
  noteHtml.classList.remove("hidden");
  webBtn.classList.add("primary");
  pdfBtn.classList.remove("primary");
  renderWebView(note);
}

function setSelection(note) {
  const downloadLink = document.getElementById("download-link");
  const sourceLink = document.getElementById("source-link");
  const webBtn = document.getElementById("web-btn");
  const pdfBtn = document.getElementById("pdf-btn");

  setText("selected-code", note.course_code || note.slug);
  setText("selected-title", note.course_title || "");

  downloadLink.href = note.pdf_path;
  sourceLink.href = note.source_url || "#";
  sourceLink.style.visibility = note.source_url ? "visible" : "hidden";

  webBtn.onclick = () => showMode("web", note);
  pdfBtn.onclick = () => showMode("pdf", note);

  showMode("web", note);
}

function renderCourseTabs(notes) {
  const courseList = document.getElementById("course-list");
  courseList.innerHTML = "";

  let activeButton = null;

  const sortedNotes = [...notes].sort((a, b) => {
    const aCode = a.course_code || a.slug || "";
    const bCode = b.course_code || b.slug || "";
    return aCode.localeCompare(bCode, undefined, { numeric: true, sensitivity: "base" });
  });

  sortedNotes.forEach((note, index) => {
    const button = document.createElement("button");
    button.type = "button";
    button.className = "course-tab";
    button.innerHTML = `<span class="code">${note.course_code || note.slug}</span><span class="title">${note.course_title || ""}</span>`;

    button.addEventListener("click", () => {
      if (activeButton) {
        activeButton.classList.remove("active");
      }
      button.classList.add("active");
      activeButton = button;
      setSelection(note);
    });

    courseList.appendChild(button);

    if (index === 0) {
      button.click();
    }
  });
}

async function loadNotes() {
  try {
    const response = await fetch("index.json", { cache: "no-store" });
    if (!response.ok) {
      throw new Error("Failed to fetch index.json");
    }

    const data = await response.json();
    const notes = data.notes || [];

    if (notes.length === 0) {
      setText("selected-code", "No notes found");
      setText("selected-title", "Add note folders under notes/ and push again.");
      return;
    }

    renderCourseTabs(notes);
  } catch (error) {
    setText("selected-code", "Unable to load notes index");
    setText("selected-title", "Please try again after the next successful build.");
    console.error(error);
  }
}

loadNotes();
