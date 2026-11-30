# Dart conventions

- For Dart classes, prefer primary constructors when Dart language version is 3.13 or newer.
- Never convert an existing primary constructor into a traditional constructor with separately declared fields.
- Do not expand a concise declaration into:
  - separately declared fields,
  - a parameter list,
  - and field assignments,
  unless explicitly requested.
- Preserve the existing use of `var`, `final`, named parameters, defaults, and `required`.
- Use primary constructors also when creating new suitable classes.
- When changing a class for another reason, preserve its existing constructor style.