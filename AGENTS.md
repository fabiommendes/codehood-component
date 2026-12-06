# codehood-elm

The `fabiommendes/codehood-component` Elm package: the API instructors use to write
interactive components for Codehood (`Codehood.Component`, `Codehood.Html`,
`Codehood.Svg`, `Codehood.Http`, `Codehood.Asset`, `Codehood.Ui`).

The package is the security boundary for instructor code. `Codehood.Html` and
`Codehood.Svg` expose an allowlist of typed elements and attributes; nothing
here may take a free tag name, a free attribute name or an unchecked URL. See
the spec in `../codehood-components/dev/specs/componentes-interativos.md`.

## Language

Level 3 (ADR 0002 in `tooling-root`): everything in English, since this is a
published package.
