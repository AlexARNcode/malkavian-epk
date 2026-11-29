function renderShows(list, language) {
  const dateFormatter = new Intl.DateTimeFormat(language === "fr" ? "fr-FR" : "en-US", {
    day: "2-digit",
    month: "short",
    year: "numeric",
    timeZone: "UTC"
  });

  const rows = [];
  for (const show of [...shows].sort((a, b) => b.date.localeCompare(a.date))) {
    const date = new Date(`${show.date}T00:00:00Z`);
    if (!/^\d{4}-\d{2}-\d{2}$/.test(show.date) || Number.isNaN(date.valueOf()) ||
        date.toISOString().slice(0, 10) !== show.date) {
      throw new Error(`Invalid show date: ${show.date}`);
    }
    if (typeof show.name !== "string" || typeof show.place !== "string" ||
        (show.detail && (typeof show.detail.fr !== "string" || typeof show.detail.en !== "string"))) {
      throw new Error(`Invalid show details for ${show.date}`);
    }

    const row = document.createElement("li");
    row.className = "show-row";
    const time = document.createElement("time");
    time.className = "show-date";
    time.dateTime = show.date;
    time.textContent = dateFormatter.format(date);
    const name = document.createElement("span");
    name.className = "show-name";
    name.textContent = show.name;
    const place = document.createElement("span");
    place.className = "show-place";
    place.textContent = show.place + (show.detail ? ` · ${show.detail[language]}` : "");
    row.append(time, name, place);
    rows.push(row);
  }

  if (!rows.length) {
    const empty = document.createElement("li");
    empty.textContent = language === "fr" ? "Aucun concert pour le moment." : "No shows listed yet.";
    rows.push(empty);
  }
  list.replaceChildren(...rows);
}
