import globals from "globals";
import pluginJs from "@eslint/js";
import tseslint from "typescript-eslint";

/** @type {import('eslint').Linter.Config[]} */
export default [
  {files: ["**/*.{js,mjs,cjs,ts}"]},
  {languageOptions: { globals: globals.browser }},
  pluginJs.configs.recommended,
  ...tseslint.configs.recommended,
  { ignores: ['build'] },
];


// import stylistic from '@stylistic/eslint-plugin'

// /** @type {import('eslint').Linter.Config[]} */
// export default [
//   {
//     ignores: ['./build/**/*'],
//     plugins: {
//       '@stylistic': stylistic
//     },
//     rules: {
//       '@stylistic/indent': ['error', 2],
//       '@stylistic/quotes': ['error', 'single'],
//     }
//   }
// ]
