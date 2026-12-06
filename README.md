# fabiommendes/codehood-component

The API for writing interactive components for [Codehood](https://codehood.dev)
pages in Elm.

A component is a visual program: it can draw, react to clicks and inputs, and
animate, but it cannot touch anything outside its own box. This package is the
security boundary for that: instructor code compiles against it only, with
`elm/html`, `elm/svg` and `elm/virtual-dom` out of reach. Everything a
component can render goes through an allowlist.

| Module | What it gives |
| :-- | :-- |
| `Codehood.Component` | `element`, the program, and animation and resize subscriptions |
| `Codehood.Html`, `.Attributes`, `.Events` | A fixed set of HTML elements, attributes and events |
| `Codehood.Svg`, `.Attributes`, `.Events` | A fixed set of SVG elements, attributes and events |
| `Codehood.Style` | Inline styles with typed properties and checked values, and the colors of the page theme as `Token`s |
| `Codehood.Ui` | Buttons, selects, sliders, toggles, cards and more, in the look of Codehood, from typed options |
| `Codehood.Url` | A validated `http(s)` URL, the only thing `href` accepts |
| `Codehood.Asset` | A file shipped with the component, the only thing `img` accepts |

`Codehood.Ui` generates the classes of a stylesheet that the page serves and the
component adopts, so no class name is written as text. Colors come from the theme
of the page, light or dark. `Style.themed` and `Svg.Attributes.themeColor` take the
same colors; a free `var(...)` is refused.

What is deliberately missing: `node`, `attribute`, `property`, `iframe`,
`script`, `style`, `link`, `meta`, `base`, `form`, `object`, `embed`, SVG
animation elements, `javascript:` URLs, `Browser`, and any `String` that names a
tag or an attribute.

## Example

```elm
module Main exposing (main)

import Codehood.Component as Component
import Codehood.Html as H
import Codehood.Html.Events as E
import Json.Decode as Decode


main : Component.Program Int ()
main =
    Component.element
        { flags = Decode.succeed ()
        , init = \_ () -> ( 0, Cmd.none )
        , update = \_ n -> ( n + 1, Cmd.none )
        , view = \_ n -> H.button [ E.onClick () ] [ H.text (String.fromInt n) ]
        , subscriptions = \_ -> Sub.none
        }
```

## Develop

```sh
elm make --docs=docs.json          # compile and check the docs
elm-test                           # unit tests
scripts/local-install.sh --check   # install into tmp/elm-home, compile fixtures/app,
                                   # and check that fixtures/forbidden/* are refused
```

`scripts/local-install.sh` lets the official compiler resolve
`fabiommendes/codehood-component` without publishing it: it builds a private `ELM_HOME` in
`tmp/elm-home`. Run Elm with `ELM_HOME=tmp/elm-home` to use it.

License: BSD-3-Clause.
