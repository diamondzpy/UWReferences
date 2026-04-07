function setText(id, value) {
  const el = document.getElementById(id);
  if (el) {
    el.textContent = value;
  }
}

function setSelection(note) {
  const pdfFrame = document.getElementById("pdf-frame");
  const downloadLink = document.getElementById("download-link");
  const sourceLink = document.getElementById("source-link");
  const viewBtn = document.getElementById("view-btn");

  const displayTitle = note.course_title || "";
  setText("selected-code", note.course_code || note.slug);
  setText("selected-title", displayTitle);

  const pdfPath = note.pdf_path;
  const embeddedPdfPath = `${pdfPath}#view=FitH`;

  pdfFrame.src = embeddedPdfPath;
  downloadLink.href = pdfPath;
  sourceLink.href = note.source_url || "#";
  sourceLink.style.visibility = note.source_url ? "visible" : "hidden";

  viewBtn.onclick = () => {
    pdfFrame.src = embeddedPdfPath;
    pdfFrame.scrollIntoView({ behavior: "smooth", block: "start" });
  };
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
