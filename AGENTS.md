# Working on the LaTeX project

- Keep manuscripts in `books/`, a separate local Git repository with no remote. Never force-add
  manuscripts to the parent repository. Keep `build/` out of commits.
- Edit chapters and sections directly in their TeX files. Preserve formulas, notation, labels,
  and references outside the requested changes.
- Prefer `kebab-case` for paths and labels such as `thm:short-name`. Follow existing conventions
  when editing a file.
- Format with `./scripts/format <file>`. Preserve the author's bracing of macro arguments,
  superscripts, and subscripts.
- Check each affected book with `./scripts/build <book>`. After changes to shared styles,
  run `./scripts/build --all` when manuscripts are available.
- Write documentation in English. Keep commits focused and summaries short. A plain summary
  or a subject like `fix(tex): correct list spacing` is fine. Branches and pull requests are optional.
  Only add remotes or push when asked.
