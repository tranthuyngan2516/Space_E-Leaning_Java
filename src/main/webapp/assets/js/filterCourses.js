
document.addEventListener("DOMContentLoaded", function () {
  const typeEl     = document.getElementById("type");
  const modeEl     = document.getElementById("mode");
  const languageEl = document.getElementById("language");
  const searchEl   = document.getElementById("search");
  const resetBtn   = document.getElementById("resetBtn");
  const cards      = Array.from(document.querySelectorAll("#courses-list .course-card"));
  const noResult   = document.getElementById("no-result");

  const norm = (s) => (s || "").toLowerCase().trim();

  function apply() {
    const selType = typeEl.value;
    const selMode = modeEl.value;
    const selLang = languageEl.value;
    const q       = norm(searchEl.value);

    let visible = 0;

    cards.forEach((card) => {
      const ok =
        (!selType || card.dataset.type === selType) &&
        (!selMode || card.dataset.mode === selMode) &&
        (!selLang || card.dataset.language === selLang) &&
        (!q || norm(card.querySelector(".card-title").innerText).includes(q) ||
               norm(card.querySelector(".card-text").innerText).includes(q));

      card.parentElement.style.display = ok ? "" : "none";
      if (ok) visible++;
    });

    if (noResult) noResult.classList.toggle("d-none", visible > 0);
  }

  typeEl.addEventListener("change", apply);
  modeEl.addEventListener("change", apply);
  languageEl.addEventListener("change", apply);
  searchEl.addEventListener("input", apply);

  if (resetBtn) {
    resetBtn.addEventListener("click", () => {
      typeEl.value = "";
      modeEl.value = "";
      languageEl.value = "";
      searchEl.value = "";
      apply();
    });
  }

  apply();
})
