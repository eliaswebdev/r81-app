import { Controller } from "@hotwired/stimulus";

// Controls theme switching between light and dark.
// - Toggles `dark` class on <html>
// - Persists choice in localStorage under key `theme`
// - Respects system preference when no explicit choice
export default class extends Controller {
  static targets = ["sun", "moon"];

  connect() {
    this.key = "theme";
    this.htmlEl = document.documentElement;
    this.setInitialTheme();
  }

  setInitialTheme() {
    const stored = localStorage.getItem(this.key);
    if (stored === "dark") {
      this.enableDark();
    } else if (stored === "light") {
      this.disableDark();
    } else if (
      window.matchMedia &&
      window.matchMedia("(prefers-color-scheme: dark)").matches
    ) {
      this.enableDark();
    } else {
      this.disableDark();
    }
  }

  toggle() {
    if (this.htmlEl.classList.contains("dark")) {
      this.disableDark(true);
    } else {
      this.enableDark(true);
    }
  }

  enableDark(persist = false) {
    this.htmlEl.classList.add("dark");
    this.showIcon("moon");
    if (persist) localStorage.setItem(this.key, "dark");
  }

  disableDark(persist = false) {
    this.htmlEl.classList.remove("dark");
    this.showIcon("sun");
    if (persist) localStorage.setItem(this.key, "light");
  }

  showIcon(name) {
    try {
      if (this.hasSunTarget)
        this.sunTarget.classList.toggle("hidden", name !== "sun");
      if (this.hasMoonTarget)
        this.moonTarget.classList.toggle("hidden", name !== "moon");
    } catch (e) {
      // targets may not be present; ignore
    }
  }
}
