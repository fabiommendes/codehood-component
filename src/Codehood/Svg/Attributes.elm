module Codehood.Svg.Attributes exposing
    ( Paint, noPaint, currentColor, color, themeColor, refPaint, fill, stroke, stopColor, floodColor
    , clipPath, mask, filter, markerStart, markerMid, markerEnd, id
    , style
    , role, ariaLabel, ariaHidden, ariaDescribedby, ariaLabelledby, focusable, tabindex
    , x, y, width, height, cx, cy, r, rx, ry, x1, y1, x2, y2, d, points, transform, viewBox, preserveAspectRatio, dx, dy, offset, textAnchor, dominantBaseline, fontSize, fontFamily, fontWeight, fontStyle, letterSpacing, textDecoration, opacity, fillOpacity, strokeOpacity, strokeWidth, strokeLinecap, strokeLinejoin, strokeDasharray, strokeDashoffset, strokeMiterlimit, fillRule, clipRule, visibility, display, pointerEvents, shapeRendering, overflow, stopOpacity, floodOpacity, gradientUnits, gradientTransform, spreadMethod, fx, fy, patternUnits, patternContentUnits, patternTransform, clipPathUnits, maskUnits, maskContentUnits, filterUnits, primitiveUnits, markerWidth, markerHeight, markerUnits, refX, refY, orient, stdDeviation, in_, in2, result, mode, operator, type_, values, k1, k2, k3, k4, colorInterpolationFilters, class
    )

{-| The attributes a component may set on SVG elements.

Attributes that carry no URL take plain strings: numbers and lengths
(`x "10"`, `width "50%"`), path data, transforms. Attributes that can refer to
something else are typed:

  - `fill` and `stroke` take a [`Paint`](#Paint): a checked color, `none`, or a
    [`Ref`](Codehood.Svg#Ref) to a gradient or pattern.
  - `clipPath`, `mask`, `filter` and the `marker*` attributes take a `Ref`.
  - `style` takes a typed [`Property`](Codehood.Style#Property).

There is no `xlinkHref`, `href`, `cursor`, `attributeName`, `begin`, `to`,
`values` of an animation, or any other attribute that could load a resource or
animate an attribute.


# Paint

@docs Paint, noPaint, currentColor, color, themeColor, refPaint, fill, stroke, stopColor, floodColor


# References

@docs clipPath, mask, filter, markerStart, markerMid, markerEnd, id


# Style

@docs style


# Accessibility

`ariaDescribedby` and `ariaLabelledby` take the [`Ref`](Codehood.Svg#Ref) of the
element that describes or labels this one. Give that element the same `Ref`,
with `id`.

@docs role, ariaLabel, ariaHidden, ariaDescribedby, ariaLabelledby, focusable, tabindex


# Geometry and presentation

@docs x, y, width, height, cx, cy, r, rx, ry, x1, y1, x2, y2, d, points, transform, viewBox, preserveAspectRatio, dx, dy, offset, textAnchor, dominantBaseline, fontSize, fontFamily, fontWeight, fontStyle, letterSpacing, textDecoration, opacity, fillOpacity, strokeOpacity, strokeWidth, strokeLinecap, strokeLinejoin, strokeDasharray, strokeDashoffset, strokeMiterlimit, fillRule, clipRule, visibility, display, pointerEvents, shapeRendering, overflow, stopOpacity, floodOpacity, gradientUnits, gradientTransform, spreadMethod, fx, fy, patternUnits, patternContentUnits, patternTransform, clipPathUnits, maskUnits, maskContentUnits, filterUnits, primitiveUnits, markerWidth, markerHeight, markerUnits, refX, refY, orient, stdDeviation, in_, in2, result, mode, operator, type_, values, k1, k2, k3, k4, colorInterpolationFilters, class

-}

import Codehood.Html.Attributes as Attributes
import Codehood.Style as Style
import Codehood.Svg as CodehoodSvg exposing (Ref)
import Html.Attributes
import Svg
import Svg.Attributes


{-| What an element is filled or stroked with.
-}
type Paint
    = Paint String


{-| Paint nothing.
-}
noPaint : Paint
noPaint =
    Paint "none"


{-| Paint with the current text color.
-}
currentColor : Paint
currentColor =
    Paint "currentColor"


{-| Paint with a color such as `"#336"`, `"rebeccapurple"` or `"rgb(1, 2, 3)"`.

A value that is not [safe](Codehood.Style#isSafeValue) becomes `noPaint`.

-}
color : String -> Paint
color value =
    if Style.isSafeValue value then
        Paint value

    else
        noPaint


{-| Paint with a color of the page theme.
-}
themeColor : Style.Token -> Paint
themeColor token =
    Paint (Style.tokenVar token)


{-| Paint with a gradient or pattern.
-}
refPaint : Ref -> Paint
refPaint target =
    Paint ("url(#" ++ CodehoodSvg.refId target ++ ")")


{-| The fill of a shape.
-}
fill : Paint -> Svg.Attribute msg
fill (Paint p) =
    Svg.Attributes.fill p


{-| The stroke of a shape.
-}
stroke : Paint -> Svg.Attribute msg
stroke (Paint p) =
    Svg.Attributes.stroke p


{-| The color of a gradient `stop`. An unsafe value is ignored.
-}
stopColor : String -> Svg.Attribute msg
stopColor value =
    colorAttribute Svg.Attributes.stopColor value


{-| The color of a `feFlood` or `feDropShadow`. An unsafe value is ignored.
-}
floodColor : String -> Svg.Attribute msg
floodColor value =
    colorAttribute Svg.Attributes.floodColor value


colorAttribute : (String -> Svg.Attribute msg) -> String -> Svg.Attribute msg
colorAttribute toAttribute value =
    if Style.isSafeValue value then
        toAttribute value

    else
        Svg.Attributes.class ""


reference : (String -> Svg.Attribute msg) -> Ref -> Svg.Attribute msg
reference toAttribute target =
    toAttribute ("url(#" ++ CodehoodSvg.refId target ++ ")")


{-| Clip an element with a `clipPath`.
-}
clipPath : Ref -> Svg.Attribute msg
clipPath =
    reference Svg.Attributes.clipPath


{-| Mask an element with a `mask`.
-}
mask : Ref -> Svg.Attribute msg
mask =
    reference Svg.Attributes.mask


{-| Apply a `filter` to an element.
-}
filter : Ref -> Svg.Attribute msg
filter =
    reference Svg.Attributes.filter


{-| The `marker` drawn at the start of a path or line.
-}
markerStart : Ref -> Svg.Attribute msg
markerStart =
    reference Svg.Attributes.markerStart


{-| The `marker` drawn at every inner vertex of a path or line.
-}
markerMid : Ref -> Svg.Attribute msg
markerMid =
    reference Svg.Attributes.markerMid


{-| The `marker` drawn at the end of a path or line.
-}
markerEnd : Ref -> Svg.Attribute msg
markerEnd =
    reference Svg.Attributes.markerEnd


{-| The id of an element, so `use` can draw it.
-}
id : Ref -> Svg.Attribute msg
id target =
    Svg.Attributes.id (CodehoodSvg.refId target)


{-| The ARIA `role` of an element.
-}
role : String -> Svg.Attribute msg
role =
    Html.Attributes.attribute "role"


{-| The accessible name of an element (`aria-label`).
-}
ariaLabel : String -> Svg.Attribute msg
ariaLabel =
    Html.Attributes.attribute "aria-label"


{-| Hide an element from assistive technology (`aria-hidden`).
-}
ariaHidden : Bool -> Svg.Attribute msg
ariaHidden hide =
    Html.Attributes.attribute "aria-hidden" (boolString hide)


{-| The element that describes this one (`aria-describedby`).
-}
ariaDescribedby : Ref -> Svg.Attribute msg
ariaDescribedby target =
    Html.Attributes.attribute "aria-describedby" (CodehoodSvg.refId target)


{-| The element that labels this one (`aria-labelledby`).
-}
ariaLabelledby : Ref -> Svg.Attribute msg
ariaLabelledby target =
    Html.Attributes.attribute "aria-labelledby" (CodehoodSvg.refId target)


{-| Whether the element can receive focus in old browsers (`focusable`).
-}
focusable : Bool -> Svg.Attribute msg
focusable can =
    Html.Attributes.attribute "focusable" (boolString can)


{-| The position of the element in the keyboard focus order (`tabindex`).
-}
tabindex : Int -> Svg.Attribute msg
tabindex =
    Html.Attributes.tabindex


boolString : Bool -> String
boolString b =
    if b then
        "true"

    else
        "false"


{-| An inline style declaration. See [`Codehood.Style`](Codehood.Style).
-}
style : Style.Property -> String -> Svg.Attribute msg
style =
    Attributes.style


{-| The `x` attribute.
-}
x : String -> Svg.Attribute msg
x =
    Svg.Attributes.x


{-| The `y` attribute.
-}
y : String -> Svg.Attribute msg
y =
    Svg.Attributes.y


{-| The `width` attribute.
-}
width : String -> Svg.Attribute msg
width =
    Svg.Attributes.width


{-| The `height` attribute.
-}
height : String -> Svg.Attribute msg
height =
    Svg.Attributes.height


{-| The `cx` attribute.
-}
cx : String -> Svg.Attribute msg
cx =
    Svg.Attributes.cx


{-| The `cy` attribute.
-}
cy : String -> Svg.Attribute msg
cy =
    Svg.Attributes.cy


{-| The `r` attribute.
-}
r : String -> Svg.Attribute msg
r =
    Svg.Attributes.r


{-| The `rx` attribute.
-}
rx : String -> Svg.Attribute msg
rx =
    Svg.Attributes.rx


{-| The `ry` attribute.
-}
ry : String -> Svg.Attribute msg
ry =
    Svg.Attributes.ry


{-| The `x1` attribute.
-}
x1 : String -> Svg.Attribute msg
x1 =
    Svg.Attributes.x1


{-| The `y1` attribute.
-}
y1 : String -> Svg.Attribute msg
y1 =
    Svg.Attributes.y1


{-| The `x2` attribute.
-}
x2 : String -> Svg.Attribute msg
x2 =
    Svg.Attributes.x2


{-| The `y2` attribute.
-}
y2 : String -> Svg.Attribute msg
y2 =
    Svg.Attributes.y2


{-| The `d` attribute.
-}
d : String -> Svg.Attribute msg
d =
    Svg.Attributes.d


{-| The `points` attribute.
-}
points : String -> Svg.Attribute msg
points =
    Svg.Attributes.points


{-| The `transform` attribute.
-}
transform : String -> Svg.Attribute msg
transform =
    Svg.Attributes.transform


{-| The `viewBox` attribute.
-}
viewBox : String -> Svg.Attribute msg
viewBox =
    Svg.Attributes.viewBox


{-| The `preserveAspectRatio` attribute.
-}
preserveAspectRatio : String -> Svg.Attribute msg
preserveAspectRatio =
    Svg.Attributes.preserveAspectRatio


{-| The `dx` attribute.
-}
dx : String -> Svg.Attribute msg
dx =
    Svg.Attributes.dx


{-| The `dy` attribute.
-}
dy : String -> Svg.Attribute msg
dy =
    Svg.Attributes.dy


{-| The `offset` attribute.
-}
offset : String -> Svg.Attribute msg
offset =
    Svg.Attributes.offset


{-| The `textAnchor` attribute.
-}
textAnchor : String -> Svg.Attribute msg
textAnchor =
    Svg.Attributes.textAnchor


{-| The `dominantBaseline` attribute.
-}
dominantBaseline : String -> Svg.Attribute msg
dominantBaseline =
    Svg.Attributes.dominantBaseline


{-| The `fontSize` attribute.
-}
fontSize : String -> Svg.Attribute msg
fontSize =
    Svg.Attributes.fontSize


{-| The `fontFamily` attribute.
-}
fontFamily : String -> Svg.Attribute msg
fontFamily =
    Svg.Attributes.fontFamily


{-| The `fontWeight` attribute.
-}
fontWeight : String -> Svg.Attribute msg
fontWeight =
    Svg.Attributes.fontWeight


{-| The `fontStyle` attribute.
-}
fontStyle : String -> Svg.Attribute msg
fontStyle =
    Svg.Attributes.fontStyle


{-| The `letterSpacing` attribute.
-}
letterSpacing : String -> Svg.Attribute msg
letterSpacing =
    Svg.Attributes.letterSpacing


{-| The `textDecoration` attribute.
-}
textDecoration : String -> Svg.Attribute msg
textDecoration =
    Svg.Attributes.textDecoration


{-| The `opacity` attribute.
-}
opacity : String -> Svg.Attribute msg
opacity =
    Svg.Attributes.opacity


{-| The `fillOpacity` attribute.
-}
fillOpacity : String -> Svg.Attribute msg
fillOpacity =
    Svg.Attributes.fillOpacity


{-| The `strokeOpacity` attribute.
-}
strokeOpacity : String -> Svg.Attribute msg
strokeOpacity =
    Svg.Attributes.strokeOpacity


{-| The `strokeWidth` attribute.
-}
strokeWidth : String -> Svg.Attribute msg
strokeWidth =
    Svg.Attributes.strokeWidth


{-| The `strokeLinecap` attribute.
-}
strokeLinecap : String -> Svg.Attribute msg
strokeLinecap =
    Svg.Attributes.strokeLinecap


{-| The `strokeLinejoin` attribute.
-}
strokeLinejoin : String -> Svg.Attribute msg
strokeLinejoin =
    Svg.Attributes.strokeLinejoin


{-| The `strokeDasharray` attribute.
-}
strokeDasharray : String -> Svg.Attribute msg
strokeDasharray =
    Svg.Attributes.strokeDasharray


{-| The `strokeDashoffset` attribute.
-}
strokeDashoffset : String -> Svg.Attribute msg
strokeDashoffset =
    Svg.Attributes.strokeDashoffset


{-| The `strokeMiterlimit` attribute.
-}
strokeMiterlimit : String -> Svg.Attribute msg
strokeMiterlimit =
    Svg.Attributes.strokeMiterlimit


{-| The `fillRule` attribute.
-}
fillRule : String -> Svg.Attribute msg
fillRule =
    Svg.Attributes.fillRule


{-| The `clipRule` attribute.
-}
clipRule : String -> Svg.Attribute msg
clipRule =
    Svg.Attributes.clipRule


{-| The `visibility` attribute.
-}
visibility : String -> Svg.Attribute msg
visibility =
    Svg.Attributes.visibility


{-| The `display` attribute.
-}
display : String -> Svg.Attribute msg
display =
    Svg.Attributes.display


{-| The `pointerEvents` attribute.
-}
pointerEvents : String -> Svg.Attribute msg
pointerEvents =
    Svg.Attributes.pointerEvents


{-| The `shapeRendering` attribute.
-}
shapeRendering : String -> Svg.Attribute msg
shapeRendering =
    Svg.Attributes.shapeRendering


{-| The `overflow` attribute.
-}
overflow : String -> Svg.Attribute msg
overflow =
    Svg.Attributes.overflow


{-| The `stopOpacity` attribute.
-}
stopOpacity : String -> Svg.Attribute msg
stopOpacity =
    Svg.Attributes.stopOpacity


{-| The `floodOpacity` attribute.
-}
floodOpacity : String -> Svg.Attribute msg
floodOpacity =
    Svg.Attributes.floodOpacity


{-| The `gradientUnits` attribute.
-}
gradientUnits : String -> Svg.Attribute msg
gradientUnits =
    Svg.Attributes.gradientUnits


{-| The `gradientTransform` attribute.
-}
gradientTransform : String -> Svg.Attribute msg
gradientTransform =
    Svg.Attributes.gradientTransform


{-| The `spreadMethod` attribute.
-}
spreadMethod : String -> Svg.Attribute msg
spreadMethod =
    Svg.Attributes.spreadMethod


{-| The `fx` attribute.
-}
fx : String -> Svg.Attribute msg
fx =
    Svg.Attributes.fx


{-| The `fy` attribute.
-}
fy : String -> Svg.Attribute msg
fy =
    Svg.Attributes.fy


{-| The `patternUnits` attribute.
-}
patternUnits : String -> Svg.Attribute msg
patternUnits =
    Svg.Attributes.patternUnits


{-| The `patternContentUnits` attribute.
-}
patternContentUnits : String -> Svg.Attribute msg
patternContentUnits =
    Svg.Attributes.patternContentUnits


{-| The `patternTransform` attribute.
-}
patternTransform : String -> Svg.Attribute msg
patternTransform =
    Svg.Attributes.patternTransform


{-| The `clipPathUnits` attribute.
-}
clipPathUnits : String -> Svg.Attribute msg
clipPathUnits =
    Svg.Attributes.clipPathUnits


{-| The `maskUnits` attribute.
-}
maskUnits : String -> Svg.Attribute msg
maskUnits =
    Svg.Attributes.maskUnits


{-| The `maskContentUnits` attribute.
-}
maskContentUnits : String -> Svg.Attribute msg
maskContentUnits =
    Svg.Attributes.maskContentUnits


{-| The `filterUnits` attribute.
-}
filterUnits : String -> Svg.Attribute msg
filterUnits =
    Svg.Attributes.filterUnits


{-| The `primitiveUnits` attribute.
-}
primitiveUnits : String -> Svg.Attribute msg
primitiveUnits =
    Svg.Attributes.primitiveUnits


{-| The `markerWidth` attribute.
-}
markerWidth : String -> Svg.Attribute msg
markerWidth =
    Svg.Attributes.markerWidth


{-| The `markerHeight` attribute.
-}
markerHeight : String -> Svg.Attribute msg
markerHeight =
    Svg.Attributes.markerHeight


{-| The `markerUnits` attribute.
-}
markerUnits : String -> Svg.Attribute msg
markerUnits =
    Svg.Attributes.markerUnits


{-| The `refX` attribute.
-}
refX : String -> Svg.Attribute msg
refX =
    Svg.Attributes.refX


{-| The `refY` attribute.
-}
refY : String -> Svg.Attribute msg
refY =
    Svg.Attributes.refY


{-| The `orient` attribute.
-}
orient : String -> Svg.Attribute msg
orient =
    Svg.Attributes.orient


{-| The `stdDeviation` attribute.
-}
stdDeviation : String -> Svg.Attribute msg
stdDeviation =
    Svg.Attributes.stdDeviation


{-| The `in` attribute.
-}
in_ : String -> Svg.Attribute msg
in_ =
    Svg.Attributes.in_


{-| The `in2` attribute.
-}
in2 : String -> Svg.Attribute msg
in2 =
    Svg.Attributes.in2


{-| The `result` attribute.
-}
result : String -> Svg.Attribute msg
result =
    Svg.Attributes.result


{-| The `mode` attribute.
-}
mode : String -> Svg.Attribute msg
mode =
    Svg.Attributes.mode


{-| The `operator` attribute.
-}
operator : String -> Svg.Attribute msg
operator =
    Svg.Attributes.operator


{-| The `type` attribute.
-}
type_ : String -> Svg.Attribute msg
type_ =
    Svg.Attributes.type_


{-| The `values` attribute.
-}
values : String -> Svg.Attribute msg
values =
    Svg.Attributes.values


{-| The `k1` attribute.
-}
k1 : String -> Svg.Attribute msg
k1 =
    Svg.Attributes.k1


{-| The `k2` attribute.
-}
k2 : String -> Svg.Attribute msg
k2 =
    Svg.Attributes.k2


{-| The `k3` attribute.
-}
k3 : String -> Svg.Attribute msg
k3 =
    Svg.Attributes.k3


{-| The `k4` attribute.
-}
k4 : String -> Svg.Attribute msg
k4 =
    Svg.Attributes.k4


{-| The `colorInterpolationFilters` attribute.
-}
colorInterpolationFilters : String -> Svg.Attribute msg
colorInterpolationFilters =
    Svg.Attributes.colorInterpolationFilters


{-| The `class` attribute.
-}
class : String -> Svg.Attribute msg
class =
    Svg.Attributes.class
