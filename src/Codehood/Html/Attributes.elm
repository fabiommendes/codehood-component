module Codehood.Html.Attributes exposing
    ( class, classList, id, title, hidden, style, role, ariaLabel, ariaHidden, Live(..), ariaLive, ariaDescribedby, ariaExpanded, ariaPressed, ariaValuenow, ariaValuemin, ariaValuemax
    , value, checked, selected, disabled, readonly, placeholder, InputType(..), type_, for
    , min, max, step, width, height, rows, cols, colspan, rowspan, tabindex, open_
    , alt, src, href
    )

{-| The attributes a component may set.

Every attribute has a fixed name. Anything that can carry a URL or arbitrary CSS
takes a checked type instead of a `String`: `href` wants a
[`Url`](Codehood.Url#Url), `src` wants an [`Asset`](Codehood.Asset#Asset) and
`style` wants a [`Property`](Codehood.Style#Property).

There is no `attribute`, `property`, `name`, `srcdoc`, `action`, `target`,
`rel`, `download` or `contenteditable`.


# General

@docs class, classList, id, title, hidden, style, role, ariaLabel, ariaHidden, Live, ariaLive, ariaDescribedby, ariaExpanded, ariaPressed, ariaValuenow, ariaValuemin, ariaValuemax


# Form controls

@docs value, checked, selected, disabled, readonly, placeholder, InputType, type_, for


# Numbers

@docs min, max, step, width, height, rows, cols, colspan, rowspan, tabindex, open_


# Links and media

@docs alt, src, href

-}

import Codehood.Asset as Asset exposing (Asset)
import Codehood.Html exposing (Attribute)
import Codehood.Style as Style
import Codehood.Url as Url exposing (Url)
import Html.Attributes


{-| Set the CSS classes of an element. Several classes are separated by spaces.
-}
class : String -> Attribute msg
class =
    Html.Attributes.class


{-| Set classes from a list of `( name, isOn )` pairs.
-}
classList : List ( String, Bool ) -> Attribute msg
classList =
    Html.Attributes.classList


{-| The `id` of an element.
-}
id : String -> Attribute msg
id =
    Html.Attributes.id


{-| The `title` of an element, shown as a tooltip.
-}
title : String -> Attribute msg
title =
    Html.Attributes.title


{-| Hide an element.
-}
hidden : Bool -> Attribute msg
hidden =
    Html.Attributes.hidden


{-| An inline style declaration. See [`Codehood.Style`](Codehood.Style).

    style Color "#336"

-}
style : Style.Property -> String -> Attribute msg
style =
    Style.style


{-| The ARIA `role` of an element.
-}
role : String -> Attribute msg
role =
    Html.Attributes.attribute "role"


{-| The accessible name of an element (`aria-label`).
-}
ariaLabel : String -> Attribute msg
ariaLabel =
    Html.Attributes.attribute "aria-label"


{-| Hide an element from assistive technology (`aria-hidden`).
-}
ariaHidden : Bool -> Attribute msg
ariaHidden hide =
    Html.Attributes.attribute "aria-hidden"
        (if hide then
            "true"

         else
            "false"
        )


{-| How eagerly a screen reader announces changes in a region (`aria-live`).
-}
type Live
    = Off
    | Polite
    | Assertive


{-| Announce changes in a region (`aria-live`).
-}
ariaLive : Live -> Attribute msg
ariaLive live =
    Html.Attributes.attribute "aria-live"
        (case live of
            Off ->
                "off"

            Polite ->
                "polite"

            Assertive ->
                "assertive"
        )


{-| The id of the element that describes this one (`aria-describedby`).
-}
ariaDescribedby : String -> Attribute msg
ariaDescribedby =
    Html.Attributes.attribute "aria-describedby"


{-| Whether the element it controls is expanded (`aria-expanded`).
-}
ariaExpanded : Bool -> Attribute msg
ariaExpanded =
    boolAttribute "aria-expanded"


{-| Whether a toggle button is pressed (`aria-pressed`).
-}
ariaPressed : Bool -> Attribute msg
ariaPressed =
    boolAttribute "aria-pressed"


{-| The current value of a range widget (`aria-valuenow`).
-}
ariaValuenow : Float -> Attribute msg
ariaValuenow n =
    Html.Attributes.attribute "aria-valuenow" (String.fromFloat n)


{-| The minimum value of a range widget (`aria-valuemin`).
-}
ariaValuemin : Float -> Attribute msg
ariaValuemin n =
    Html.Attributes.attribute "aria-valuemin" (String.fromFloat n)


{-| The maximum value of a range widget (`aria-valuemax`).
-}
ariaValuemax : Float -> Attribute msg
ariaValuemax n =
    Html.Attributes.attribute "aria-valuemax" (String.fromFloat n)


boolAttribute : String -> Bool -> Attribute msg
boolAttribute name b =
    Html.Attributes.attribute name
        (if b then
            "true"

         else
            "false"
        )


{-| The value of a form control.
-}
value : String -> Attribute msg
value =
    Html.Attributes.value


{-| Whether a checkbox or radio is checked.
-}
checked : Bool -> Attribute msg
checked =
    Html.Attributes.checked


{-| Whether an `option` is selected.
-}
selected : Bool -> Attribute msg
selected =
    Html.Attributes.selected


{-| Disable a form control.
-}
disabled : Bool -> Attribute msg
disabled =
    Html.Attributes.disabled


{-| Make a form control read only.
-}
readonly : Bool -> Attribute msg
readonly =
    Html.Attributes.readonly


{-| Hint text for an empty control.
-}
placeholder : String -> Attribute msg
placeholder =
    Html.Attributes.placeholder


{-| The kinds of `input` a component may use. Types that open files, submit
forms or load images are not available.
-}
type InputType
    = TextInput
    | NumberInput
    | RangeInput
    | CheckboxInput
    | RadioInput
    | ColorInput


{-| The type of an `input`.
-}
type_ : InputType -> Attribute msg
type_ inputType =
    Html.Attributes.attribute "type"
        (case inputType of
            TextInput ->
                "text"

            NumberInput ->
                "number"

            RangeInput ->
                "range"

            CheckboxInput ->
                "checkbox"

            RadioInput ->
                "radio"

            ColorInput ->
                "color"
        )


{-| The `id` of the control a `label` is for.
-}
for : String -> Attribute msg
for =
    Html.Attributes.for


{-| The minimum of a number or range input.
-}
min : Float -> Attribute msg
min n =
    Html.Attributes.min (String.fromFloat n)


{-| The maximum of a number or range input.
-}
max : Float -> Attribute msg
max n =
    Html.Attributes.max (String.fromFloat n)


{-| The step of a number or range input.
-}
step : Float -> Attribute msg
step n =
    Html.Attributes.step (String.fromFloat n)


{-| The width of an element, in pixels.
-}
width : Int -> Attribute msg
width =
    Html.Attributes.width


{-| The height of an element, in pixels.
-}
height : Int -> Attribute msg
height =
    Html.Attributes.height


{-| The number of visible rows of a `textarea`.
-}
rows : Int -> Attribute msg
rows =
    Html.Attributes.rows


{-| The number of visible columns of a `textarea`.
-}
cols : Int -> Attribute msg
cols =
    Html.Attributes.cols


{-| How many columns a table cell spans.
-}
colspan : Int -> Attribute msg
colspan =
    Html.Attributes.colspan


{-| How many rows a table cell spans.
-}
rowspan : Int -> Attribute msg
rowspan =
    Html.Attributes.rowspan


{-| The tab order of an element.
-}
tabindex : Int -> Attribute msg
tabindex =
    Html.Attributes.tabindex


{-| Whether a `details` element is open.
-}
open_ : Bool -> Attribute msg
open_ isOpen =
    if isOpen then
        Html.Attributes.attribute "open" ""

    else
        Html.Attributes.class ""


{-| The alternative text of an image.
-}
alt : String -> Attribute msg
alt =
    Html.Attributes.alt


{-| The source of an `img`. Only a component asset is accepted.
-}
src : Asset -> Attribute msg
src asset =
    Html.Attributes.src (Asset.toUrl asset)


{-| The target of an `a`. Only `http` and `https` URLs are accepted.
-}
href : Url -> Attribute msg
href url =
    Html.Attributes.href (Url.toString url)
