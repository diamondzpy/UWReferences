async function loadNotes() {
  const summary = document.getElementById("summary");
  const grid = document.getElementById("notes-grid");

  try {
    const response = await fetch("index.json", { cache: "no-store" });
    if (!response.ok) {
      throw new Error("Failed to fetch index.json");
    }

    const data = await response.json();
    const notes = data.notes || [];

    if (notes.length === 0) {
      summary.textContent = "No notes published yet.";
      return;
    }

    summary.textContent = `${notes.length} note set${notes.length === 1 ? "" : "s"} available. Last site build: ${data.generated_at}.`;

    for (const note of notes) {
      const card = document.createElement("article");
      card.className = "note-card";

      const termLine = note.term ? `${note.term} • ` : "";
      const updatedLine = note.last_updated ? `Updated ${note.last_updated}` : "";

      const tagHtml = (note.tags || [])
        .map((tag) => `<span class="tag">${tag}</span>`)
        .join("");

      const sourceLink = note.source_url
        ? `<a class="btn" href="${note.source_url}" target="_blank" rel="noreferrer">Source</a>`
        : "";

      card.innerHTML = `
        <h3 class="note-title">${note.title}</h3>
        <div class="note-meta">${termLine}${updatedLine}</div>
        <p class="note-desc">${note.description || "No description provided."}</p>
        <div class="tag-list">${tagHtml}</div>
        <div class="actions">
          <a class="btn primary" href="${note.pdf_path}" target="_blank" rel="noreferrer">View PDF</a>
          <a class="btn" href="${note.pdf_path}" download>Download</a>
          ${sourceLink}
        </div>
      `;

      grid.appendChild(card);
    }
  } catch (error) {
    summary.textContent = "Unable to load notes index right now.";
    console.error(error);
  }
}

loadNotes();
