const tabs = [...document.querySelectorAll(".tabs a")];
const contents = document.querySelector("#contents");
const search = document.querySelector("input[type=search]");
const menu = document.querySelector("#menu");
const theme = document.querySelector("#theme");
const root = document.documentElement;
const courses = new Map();
let current;
let active;

function setMenu(open) {
  menu.setAttribute("aria-expanded", open);
  document.querySelector("#sidebar").classList.toggle("open", open);
}

theme.setAttribute("aria-pressed", root.dataset.theme === "dark");
theme.onclick = () => {
  root.dataset.theme = root.dataset.theme === "dark" ? "light" : "dark";
  theme.setAttribute("aria-pressed", root.dataset.theme === "dark");
  localStorage.setItem("theme", root.dataset.theme);
};
menu.onclick = () => setMenu(menu.getAttribute("aria-expanded") !== "true");
document.querySelector("main").onclick = () => setMenu(false);
contents.onclick = event => {
  if (event.target.closest("a")) setMenu(false);
};

function outline(article) {
  const nav = document.createElement("div");
  const topics = [];
  let group;
  for (const heading of article.querySelectorAll("h2, h3, h4")) {
    const name = heading.textContent.trim();
    const key = name.toLowerCase().replace(/[^a-z0-9]+/g, "-").replace(/^-|-$/g, "");
    const id = article.id + "/" + key;
    heading.id = document.getElementById(id) ? id + "-" + topics.length : id;

    if (heading.tagName === "H2") {
      group = document.createElement("details");
      const summary = document.createElement("summary");
      summary.textContent = name;
      group.append(summary);
      nav.append(group);
      continue;
    }

    const link = document.createElement("a");
    link.href = "#" + heading.id;
    link.innerHTML = heading.innerHTML;
    link.querySelector(".tag")?.remove();
    link.classList.toggle("nested", heading.tagName === "H4");
    group.append(link);
    const label = [group.firstChild.textContent, heading.dataset.reference, name].join(" ");
    topics.push({ heading, link, group, name: label.toLowerCase() });
  }
  return { article, nav, topics };
}

function filterTopics() {
  const term = search.value.trim().toLowerCase().replaceAll("'", '’');
  for (const topic of current.topics) {
    topic.link.hidden = !topic.name.includes(term);
  }
  for (const group of current.nav.children) {
    group.hidden = !group.querySelector("a:not([hidden])");
    group.open = term ? !group.hidden : group === active?.group;
  }
  document.querySelector("#empty").hidden = !!contents.querySelector("a:not([hidden])");
}

search.oninput = filterTopics;
search.onkeydown = event => {
  if (event.key === "Enter") contents.querySelector("a:not([hidden])")?.click();
};
document.addEventListener("keydown", event => {
  if (event.key === "/" && !event.metaKey && !event.ctrlKey && event.target !== search) {
    event.preventDefault();
    if (menu.offsetWidth) setMenu(true);
    search.focus();
  }
  if (event.key === "Escape") {
    search.value = "";
    search.blur();
    filterTopics();
    setMenu(false);
  }
});

function trackTopic() {
  if (!current) return;
  const { topics } = current;
  const line = document.querySelector("header").offsetHeight + 48;
  const next = topics.findLast(item => item.heading.getBoundingClientRect().top <= line) || topics[0];
  if (!next || next === active) return;
  active?.link.removeAttribute("aria-current");
  active = next;
  active.link.setAttribute("aria-current", "location");
  if (search.value) return;
  active.group.open = true;
  const box = active.link.getBoundingClientRect();
  if (box.top < contents.getBoundingClientRect().top || box.bottom > innerHeight) {
    contents.scrollTop += box.top - innerHeight / 2;
  }
}

async function showCourse() {
  const id = location.hash.slice(1).split("/")[0];
  const tab = tabs.find(item => item.hash === "#" + id) || tabs[0];
  const article = document.getElementById(tab.hash.slice(1));
  setMenu(false);
  if (article !== current?.article) {
    active?.link.removeAttribute("aria-current");
    if (current) current.article.hidden = true;
    for (const item of tabs) item.removeAttribute("aria-current");
    tab.setAttribute("aria-current", "page");
    article.hidden = false;
    document.title = tab.textContent + " · " + article.querySelector("h1").textContent + " | UW References";
    if (!courses.has(article)) courses.set(article, outline(article));
    current = courses.get(article);
    search.value = "";
    contents.replaceChildren(current.nav);
    contents.scrollTop = 0;
    active = null;
    filterTopics();
    window.scrollTo(0, 0);
    current.ready ??= MathJax.startup.promise.then(() => MathJax.typesetPromise([article, current.nav]));
  }
  const hash = location.hash;
  await current.ready;
  await document.fonts.ready;
  if (hash !== location.hash) return;
  const target = document.getElementById(hash.slice(1));
  if (target && article.contains(target) && target !== article) target.scrollIntoView();
  else window.scrollTo(0, 0);
  trackTopic();
}

window.addEventListener("scroll", trackTopic, { passive: true });
window.addEventListener("hashchange", showCourse);
showCourse();
