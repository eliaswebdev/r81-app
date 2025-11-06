/** @type {import('tailwindcss').Config} */
module.exports = {
  // Use the class strategy so adding `dark` on the <html> element toggles
  // the dark variants (e.g. `dark:bg-gray-900`). Using the array form
  // ensures compatibility with Tailwind CLI v4+ expectations.
  darkMode: ["class"],
  content: [
    "./app/views/**/*.html.erb",
    "./app/helpers/**/*.rb",
    "./app/javascript/**/*.js",
    "./app/assets/stylesheets/**/*.css",
    "./app/assets/**/*.html",
  ],
  theme: {
    extend: {},
  },
  plugins: [
    require("@tailwindcss/forms"),
    // ...outros plugins
  ],
};
