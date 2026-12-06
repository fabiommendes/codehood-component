module Codehood.Svg exposing
    ( Svg, text
    , Ref, ref, refId
    , svg, g, defs, path, rect, circle, ellipse, line, polyline, polygon, text_, tspan, title, desc
    , linearGradient, radialGradient, stop, clipPath, mask, marker, pattern
    , filter, feGaussianBlur, feOffset, feBlend, feColorMatrix, feMerge, feMergeNode, feFlood, feComposite, feDropShadow, feImage
    , symbol, use, image, foreignObject
    )

{-| The SVG elements a component may render.

This is an allowlist. Animation elements (`animate`, `set`, `animateMotion`,
`animateTransform`), `script`, `style`, `a`, `textPath` and any generic `node`
are not available: animate with
[`onAnimationFrame`](Codehood.Component#onAnimationFrame) instead.

Elements that others refer to by `url(#id)` (gradients, clip paths, masks,
markers, patterns and filters) take a [`Ref`](#Ref) as their first argument.
That makes the reference and the element agree on the id, and keeps a reference
from ever pointing at an external URL. `use` takes a `Ref` and `image` an
[`Asset`](Codehood.Asset#Asset).

@docs Svg, text


# References

@docs Ref, ref, refId


# Shapes and text

@docs svg, g, defs, path, rect, circle, ellipse, line, polyline, polygon, text_, tspan, title, desc


# Gradients, clipping and masking

@docs linearGradient, radialGradient, stop, clipPath, mask, marker, pattern


# Filters

@docs filter, feGaussianBlur, feOffset, feBlend, feColorMatrix, feMerge, feMergeNode, feFlood, feComposite, feDropShadow, feImage


# Reuse and embedding

@docs symbol, use, image, foreignObject

-}

import Codehood.Asset as Asset exposing (Asset)
import Codehood.Html as Html
import Svg
import Svg.Attributes


{-| A piece of SVG.
-}
type alias Svg msg =
    Svg.Svg msg


{-| A text node inside SVG.
-}
text : String -> Svg msg
text =
    Svg.text


{-| The id of an element that other elements refer to, for example with
`fill (refPaint r)` or `use r []`.

Build it with [`ref`](#ref). It can only hold `A-Z a-z 0-9 _ -`.

-}
type Ref
    = Ref String


{-| Make a reference from a name. Every character that is not a letter, a digit,
`_` or `-` becomes `_`, and an empty name becomes `_`.

    refId (ref "a b/c") --> "a_b_c"

-}
ref : String -> Ref
ref name =
    if String.isEmpty name then
        Ref "_"

    else
        Ref (String.map safeChar name)


safeChar : Char -> Char
safeChar c =
    if (Char.isAlphaNum c && Char.toCode c < 128) || c == '_' || c == '-' then
        c

    else
        '_'


{-| The sanitized id of a reference.
-}
refId : Ref -> String
refId (Ref id) =
    id


withId : Ref -> List (Svg.Attribute msg) -> List (Svg.Attribute msg)
withId (Ref id) attrs =
    Svg.Attributes.id id :: attrs


{-| The root `<svg>` element.
-}
svg : List (Svg.Attribute msg) -> List (Svg msg) -> Svg msg
svg =
    Svg.svg


{-| A `<g>` group.
-}
g : List (Svg.Attribute msg) -> List (Svg msg) -> Svg msg
g =
    Svg.g


{-| A `<defs>` container for referenced elements.
-}
defs : List (Svg.Attribute msg) -> List (Svg msg) -> Svg msg
defs =
    Svg.defs


{-| A `<path>`; the `d` attribute holds the path data.
-}
path : List (Svg.Attribute msg) -> List (Svg msg) -> Svg msg
path =
    Svg.path


{-| A `<rect>`.
-}
rect : List (Svg.Attribute msg) -> List (Svg msg) -> Svg msg
rect =
    Svg.rect


{-| A `<circle>`.
-}
circle : List (Svg.Attribute msg) -> List (Svg msg) -> Svg msg
circle =
    Svg.circle


{-| An `<ellipse>`.
-}
ellipse : List (Svg.Attribute msg) -> List (Svg msg) -> Svg msg
ellipse =
    Svg.ellipse


{-| A `<line>`.
-}
line : List (Svg.Attribute msg) -> List (Svg msg) -> Svg msg
line =
    Svg.line


{-| A `<polyline>`.
-}
polyline : List (Svg.Attribute msg) -> List (Svg msg) -> Svg msg
polyline =
    Svg.polyline


{-| A `<polygon>`.
-}
polygon : List (Svg.Attribute msg) -> List (Svg msg) -> Svg msg
polygon =
    Svg.polygon


{-| A `<text>` element.
-}
text_ : List (Svg.Attribute msg) -> List (Svg msg) -> Svg msg
text_ =
    Svg.text_


{-| A `<tspan>`.
-}
tspan : List (Svg.Attribute msg) -> List (Svg msg) -> Svg msg
tspan =
    Svg.tspan


{-| A `<title>`, the tooltip of its parent.
-}
title : List (Svg.Attribute msg) -> List (Svg msg) -> Svg msg
title =
    Svg.title


{-| A `<desc>`, the description of its parent.
-}
desc : List (Svg.Attribute msg) -> List (Svg msg) -> Svg msg
desc =
    Svg.desc


{-| A gradient `<stop>`.
-}
stop : List (Svg.Attribute msg) -> List (Svg msg) -> Svg msg
stop =
    Svg.stop


{-| A `<feGaussianBlur>` filter primitive.
-}
feGaussianBlur : List (Svg.Attribute msg) -> List (Svg msg) -> Svg msg
feGaussianBlur =
    Svg.feGaussianBlur


{-| A `<feOffset>` filter primitive.
-}
feOffset : List (Svg.Attribute msg) -> List (Svg msg) -> Svg msg
feOffset =
    Svg.feOffset


{-| A `<feBlend>` filter primitive.
-}
feBlend : List (Svg.Attribute msg) -> List (Svg msg) -> Svg msg
feBlend =
    Svg.feBlend


{-| A `<feColorMatrix>` filter primitive.
-}
feColorMatrix : List (Svg.Attribute msg) -> List (Svg msg) -> Svg msg
feColorMatrix =
    Svg.feColorMatrix


{-| A `<feMerge>` filter primitive.
-}
feMerge : List (Svg.Attribute msg) -> List (Svg msg) -> Svg msg
feMerge =
    Svg.feMerge


{-| A `<feMergeNode>`, a child of `feMerge`.
-}
feMergeNode : List (Svg.Attribute msg) -> List (Svg msg) -> Svg msg
feMergeNode =
    Svg.feMergeNode


{-| A `<feFlood>` filter primitive.
-}
feFlood : List (Svg.Attribute msg) -> List (Svg msg) -> Svg msg
feFlood =
    Svg.feFlood


{-| A `<feComposite>` filter primitive.
-}
feComposite : List (Svg.Attribute msg) -> List (Svg msg) -> Svg msg
feComposite =
    Svg.feComposite


{-| A `<feDropShadow>` filter primitive.
-}
feDropShadow : List (Svg.Attribute msg) -> List (Svg msg) -> Svg msg
feDropShadow =
    Svg.node "feDropShadow"


{-| A `<linearGradient>` that other elements refer to through its [`Ref`](#Ref).
-}
linearGradient : Ref -> List (Svg.Attribute msg) -> List (Svg msg) -> Svg msg
linearGradient r attrs children =
    Svg.linearGradient (withId r attrs) children


{-| A `<radialGradient>` that other elements refer to through its [`Ref`](#Ref).
-}
radialGradient : Ref -> List (Svg.Attribute msg) -> List (Svg msg) -> Svg msg
radialGradient r attrs children =
    Svg.radialGradient (withId r attrs) children


{-| A `<clipPath>` that other elements refer to through its [`Ref`](#Ref).
-}
clipPath : Ref -> List (Svg.Attribute msg) -> List (Svg msg) -> Svg msg
clipPath r attrs children =
    Svg.clipPath (withId r attrs) children


{-| A `<mask>` that other elements refer to through its [`Ref`](#Ref).
-}
mask : Ref -> List (Svg.Attribute msg) -> List (Svg msg) -> Svg msg
mask r attrs children =
    Svg.mask (withId r attrs) children


{-| A `<marker>` that other elements refer to through its [`Ref`](#Ref).
-}
marker : Ref -> List (Svg.Attribute msg) -> List (Svg msg) -> Svg msg
marker r attrs children =
    Svg.marker (withId r attrs) children


{-| A `<pattern>` that other elements refer to through its [`Ref`](#Ref).
-}
pattern : Ref -> List (Svg.Attribute msg) -> List (Svg msg) -> Svg msg
pattern r attrs children =
    Svg.pattern (withId r attrs) children


{-| A `<filter>` that other elements refer to through its [`Ref`](#Ref).
-}
filter : Ref -> List (Svg.Attribute msg) -> List (Svg msg) -> Svg msg
filter r attrs children =
    Svg.filter (withId r attrs) children


{-| A `<symbol>`: a reusable graphic that [`use`](#use) draws through its [`Ref`](#Ref).
-}
symbol : Ref -> List (Svg.Attribute msg) -> List (Svg msg) -> Svg msg
symbol r attrs children =
    Svg.symbol (withId r attrs) children


{-| A `<use>` that draws the element with the given [`Ref`](#Ref).
-}
use : Ref -> List (Svg.Attribute msg) -> Svg msg
use (Ref id) attrs =
    Svg.use (Svg.Attributes.xlinkHref ("#" ++ id) :: attrs) []


{-| An `<image>` of a component asset.
-}
image : Asset -> List (Svg.Attribute msg) -> Svg msg
image asset attrs =
    Svg.image (Svg.Attributes.xlinkHref (Asset.toUrl asset) :: attrs) []


{-| A `<feImage>` filter primitive that loads a component asset.
-}
feImage : Asset -> List (Svg.Attribute msg) -> Svg msg
feImage asset attrs =
    Svg.feImage (Svg.Attributes.xlinkHref (Asset.toUrl asset) :: attrs) []


{-| A `<foreignObject>` holding HTML. Its children must be `Codehood.Html` values.
-}
foreignObject : List (Svg.Attribute msg) -> List (Html.Html msg) -> Svg msg
foreignObject =
    Svg.foreignObject
