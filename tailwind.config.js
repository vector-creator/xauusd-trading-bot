const { themeColors } = require("./theme.config");
themeColors.tint = themeColors.primary;
const plugin = require("tailwindcss/plugin");

const tailwindColors = Object.fromEntries(
  Object.entries(themeColors).map(([name, swatch]) => {
    // Skip tint if it's already defined as an alias
    if (name === 'tint' && themeColors.primary) {
      return [name, {
        DEFAULT: `var(--color-${name})`,
        light: themeColors.primary.light,
        dark: themeColors.primary.dark,
      }];
    }
    return [name, {
      DEFAULT: `var(--color-${name})`,
      light: swatch.light,
      dark: swatch.dark,
    }];
  }),
);

/** @type {import('tailwindcss').Config} */
module.exports = {
  darkMode: "class",
  content: ["./app/**/*.{js,ts,tsx}", "./components/**/*.{js,ts,tsx}", "./lib/**/*.{js,ts,tsx}", "./hooks/**/*.{js,ts,tsx}", "./screens/**/*.{js,ts,tsx}"],
  presets: [require("nativewind/preset")],
  theme: {
    extend: {
      colors: {
        ...tailwindColors,
        tint: {
          DEFAULT: 'var(--color-tint)',
          light: themeColors.primary.light,
          dark: themeColors.primary.dark,
        },
      },
    },
  },
  plugins: [
    plugin(({ addVariant, matchUtilities }) => {
      addVariant("light", ':root:not([data-theme="dark"]) &');
      addVariant("dark", ':root[data-theme="dark"] &');
      matchUtilities(
        {
          highlight: (value) => ({
            boxShadow: `inset 0 1px 0 0 ${value}`,
          }),
        },
        { values: tailwindColors }
      );
    }),
  ],
};
