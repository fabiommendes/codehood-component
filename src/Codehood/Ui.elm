module Codehood.Ui exposing
    ( Option, attr, onClick, disabled, ariaLabel, title
    , neutral, primary, secondary, accent, info, success, warning, error
    , extraSmall, small, medium, large, extraLarge
    , outline, ghost, soft, dash, link, active, square, circle, wide, block, bordered, side, vertical, joinItem
    , ButtonOption, button
    , SelectOption, select
    , RangeOption, range
    , ToggleOption, toggle, checkbox, radio
    , InputOption, placeholder, textInput, numberInput
    , BadgeOption, badge, KbdOption, kbd, ProgressOption, progress
    , CardOption, card, cardBody, cardTitle, cardActions
    , JoinOption, join
    )

{-| Controls that look like the rest of Codehood.

The page serves a stylesheet (the "kit") with the [daisyUI](https://daisyui.com)
classes of these controls, and the component adopts it. This module generates
those classes from typed options, so a component cannot ask for a class that
does not exist, and the colors follow the light and dark themes of the page.

    Ui.button [ Ui.primary, Ui.small, Ui.onClick Play ] [ H.text "Play" ]

    Ui.range [ Ui.accent ]
        { min = 1, max = 30, step = 1, value = model.speed, onInput = SetSpeed }

Options are typed by what they apply to: `Ui.select [ Ui.outline ] ...` does not
compile, because a select has no outline.

In the kit the controls have their own sizes. Mix them with the layout and
text elements of [`Codehood.Html`](Codehood.Html) as usual.


# Options

@docs Option, attr, onClick, disabled, ariaLabel, title


## Colors

@docs neutral, primary, secondary, accent, info, success, warning, error


## Sizes

@docs extraSmall, small, medium, large, extraLarge


## Looks and shapes

@docs outline, ghost, soft, dash, link, active, square, circle, wide, block, bordered, side, vertical, joinItem


# Buttons

@docs ButtonOption, button


# Choices

@docs SelectOption, select


# Sliders

@docs RangeOption, range


# Switches and checks

@docs ToggleOption, toggle, checkbox, radio


# Text and numbers

@docs InputOption, placeholder, textInput, numberInput


# Small displays

@docs BadgeOption, badge, KbdOption, kbd, ProgressOption, progress


# Cards

@docs CardOption, card, cardBody, cardTitle, cardActions


# Groups

@docs JoinOption, join

-}

import Codehood.Html as H exposing (Attribute, Html)
import Codehood.Html.Attributes as A
import Html.Events
import Json.Decode as Decode exposing (Decoder)



-- OPTIONS


{-| A setting of a control: a color, a size, a look or an attribute.

The first type parameter lists what the option applies to, so each control
accepts only its own options.

-}
type Option applies msg
    = Suffix String
    | Fixed String
    | Attr (Attribute msg)


{-| Any attribute or event of [`Codehood.Html.Attributes`](Codehood.Html.Attributes)
and [`Codehood.Html.Events`](Codehood.Html.Events).

An attribute that sets `class` replaces the classes of the control. Use it for
events, `id`, `style` and the like.

-}
attr : Attribute msg -> Option applies msg
attr =
    Attr


{-| Run a message on click.
-}
onClick : msg -> Option applies msg
onClick message =
    Attr (Html.Events.onClick message)


{-| Turn the control off.
-}
disabled : Bool -> Option applies msg
disabled flag =
    Attr (A.disabled flag)


{-| The name a screen reader announces for the control.
-}
ariaLabel : String -> Option applies msg
ariaLabel label =
    Attr (A.ariaLabel label)


{-| The tooltip of the control.
-}
title : String -> Option applies msg
title text =
    Attr (A.title text)


{-| The neutral color.
-}
neutral : Option { a | color : () } msg
neutral =
    Suffix "neutral"


{-| The main color of the page.
-}
primary : Option { a | color : () } msg
primary =
    Suffix "primary"


{-| The second color of the page.
-}
secondary : Option { a | color : () } msg
secondary =
    Suffix "secondary"


{-| The accent color of the page.
-}
accent : Option { a | color : () } msg
accent =
    Suffix "accent"


{-| The color of information.
-}
info : Option { a | color : () } msg
info =
    Suffix "info"


{-| The color of success.
-}
success : Option { a | color : () } msg
success =
    Suffix "success"


{-| The color of a warning.
-}
warning : Option { a | color : () } msg
warning =
    Suffix "warning"


{-| The color of an error.
-}
error : Option { a | color : () } msg
error =
    Suffix "error"


{-| The smallest size.
-}
extraSmall : Option { a | size : () } msg
extraSmall =
    Suffix "xs"


{-| A small size.
-}
small : Option { a | size : () } msg
small =
    Suffix "sm"


{-| The default size, spelled out.
-}
medium : Option { a | size : () } msg
medium =
    Suffix "md"


{-| A large size.
-}
large : Option { a | size : () } msg
large =
    Suffix "lg"


{-| The largest size.
-}
extraLarge : Option { a | size : () } msg
extraLarge =
    Suffix "xl"


{-| Only the outline is colored.
-}
outline : Option { a | outline : () } msg
outline =
    Suffix "outline"


{-| No background until the pointer is over it.
-}
ghost : Option { a | ghost : () } msg
ghost =
    Suffix "ghost"


{-| A soft, tinted background.
-}
soft : Option { a | soft : () } msg
soft =
    Suffix "soft"


{-| A dashed outline.
-}
dash : Option { a | dash : () } msg
dash =
    Suffix "dash"


{-| Looks like a link.
-}
link : Option { a | link : () } msg
link =
    Suffix "link"


{-| Looks pressed.
-}
active : Option { a | active : () } msg
active =
    Suffix "active"


{-| A square button, for an icon or a symbol.
-}
square : Option { a | square : () } msg
square =
    Suffix "square"


{-| A round button, for an icon or a symbol.
-}
circle : Option { a | circle : () } msg
circle =
    Suffix "circle"


{-| A wider button.
-}
wide : Option { a | wide : () } msg
wide =
    Suffix "wide"


{-| A button as wide as its container.
-}
block : Option { a | block : () } msg
block =
    Suffix "block"


{-| A card with a border.
-}
bordered : Option { a | bordered : () } msg
bordered =
    Suffix "border"


{-| A card with the image beside the body instead of above it.
-}
side : Option { a | side : () } msg
side =
    Suffix "side"


{-| A [`join`](#join) that stacks its items.
-}
vertical : Option { a | vertical : () } msg
vertical =
    Suffix "vertical"


{-| An item of a [`join`](#join): its corners and border blend into its neighbors.
-}
joinItem : Option { a | joinItem : () } msg
joinItem =
    Fixed "join-item"


{-| The classes and attributes of a control called `base`.

A suffix option becomes `base-suffix`, as in `btn-primary`.

-}
render : String -> List (Option applies msg) -> List (Attribute msg) -> List (Attribute msg)
render base options extra =
    let
        classes : List String
        classes =
            List.filterMap
                (\option ->
                    case option of
                        Suffix suffix ->
                            Just (base ++ "-" ++ suffix)

                        Fixed name ->
                            Just name

                        Attr _ ->
                            Nothing
                )
                options

        attrs : List (Attribute msg)
        attrs =
            List.filterMap
                (\option ->
                    case option of
                        Attr a ->
                            Just a

                        _ ->
                            Nothing
                )
                options
    in
    A.class (String.join " " (base :: classes)) :: (extra ++ attrs)



-- BUTTON


{-| An option of a [`button`](#button): color, size, `outline`, `ghost`, `soft`,
`dash`, `link`, `active`, `square`, `circle`, `wide`, `block` and `joinItem`.
-}
type alias ButtonOption msg =
    Option
        { color : ()
        , size : ()
        , outline : ()
        , ghost : ()
        , soft : ()
        , dash : ()
        , link : ()
        , active : ()
        , square : ()
        , circle : ()
        , wide : ()
        , block : ()
        , joinItem : ()
        }
        msg


{-| A button.
-}
button : List (ButtonOption msg) -> List (Html msg) -> Html msg
button options children =
    H.button (render "btn" options []) children



-- SELECT


{-| An option of a [`select`](#select): color, size, `ghost` and `joinItem`.
-}
type alias SelectOption msg =
    Option { color : (), size : (), ghost : (), joinItem : () } msg


{-| A drop-down list of choices.

    Ui.select []
        { selected = model.sort
        , onSelect = PickSort
        , choices = [ { value = "bubble", label = "Bubble sort" } ]
        }

-}
select :
    List (SelectOption msg)
    ->
        { selected : String
        , onSelect : String -> msg
        , choices : List { value : String, label : String }
        }
    -> Html msg
select options config =
    H.select
        (render "select" options [ Html.Events.onInput config.onSelect ])
        (List.map
            (\choice ->
                H.option
                    [ A.value choice.value, A.selected (choice.value == config.selected) ]
                    [ H.text choice.label ]
            )
            config.choices
        )



-- RANGE


{-| An option of a [`range`](#range): color and size.
-}
type alias RangeOption msg =
    Option { color : (), size : () } msg


{-| A slider.

`onInput` is called with every value as the thumb moves.

-}
range :
    List (RangeOption msg)
    -> { min : Float, max : Float, step : Float, value : Float, onInput : Float -> msg }
    -> Html msg
range options config =
    H.input
        (render "range"
            options
            [ A.type_ A.RangeInput
            , A.min config.min
            , A.max config.max
            , A.step config.step
            , A.value (String.fromFloat config.value)
            , onFloatInput config.onInput
            ]
        )
        []



-- TOGGLE, CHECKBOX, RADIO


{-| An option of a [`toggle`](#toggle), [`checkbox`](#checkbox) or [`radio`](#radio): color and size.
-}
type alias ToggleOption msg =
    Option { color : (), size : () } msg


{-| An on and off switch.
-}
toggle : List (ToggleOption msg) -> { checked : Bool, onCheck : Bool -> msg } -> Html msg
toggle =
    checkable "toggle" A.CheckboxInput


{-| A box that is checked or not.
-}
checkbox : List (ToggleOption msg) -> { checked : Bool, onCheck : Bool -> msg } -> Html msg
checkbox =
    checkable "checkbox" A.CheckboxInput


{-| One choice among several. `onSelect` is sent when the user picks it; the
component decides which radio is `checked`.
-}
radio : List (ToggleOption msg) -> { checked : Bool, onSelect : msg } -> Html msg
radio options config =
    checkable "radio" A.RadioInput options { checked = config.checked, onCheck = \_ -> config.onSelect }


checkable :
    String
    -> A.InputType
    -> List (Option applies msg)
    -> { checked : Bool, onCheck : Bool -> msg }
    -> Html msg
checkable base inputType options config =
    H.input
        (render base
            options
            [ A.type_ inputType
            , A.checked config.checked
            , Html.Events.onCheck config.onCheck
            ]
        )
        []



-- INPUT


{-| An option of a [`textInput`](#textInput) or [`numberInput`](#numberInput):
color, size, `ghost`, `joinItem`, and `placeholder`.
-}
type alias InputOption msg =
    Option { color : (), size : (), ghost : (), joinItem : (), placeholder : () } msg


{-| The hint shown while a text field is empty.
-}
placeholder : String -> Option { a | placeholder : () } msg
placeholder text =
    Attr (A.placeholder text)


{-| A one-line text field.
-}
textInput : List (InputOption msg) -> { value : String, onInput : String -> msg } -> Html msg
textInput options config =
    H.input
        (render "input"
            options
            [ A.type_ A.TextInput
            , A.value config.value
            , Html.Events.onInput config.onInput
            ]
        )
        []


{-| A number field. `onInput` is not called while the text is not a number.
-}
numberInput :
    List (InputOption msg)
    -> { min : Float, max : Float, step : Float, value : Float, onInput : Float -> msg }
    -> Html msg
numberInput options config =
    H.input
        (render "input"
            options
            [ A.type_ A.NumberInput
            , A.min config.min
            , A.max config.max
            , A.step config.step
            , A.value (String.fromFloat config.value)
            , onFloatInput config.onInput
            ]
        )
        []


onFloatInput : (Float -> msg) -> Attribute msg
onFloatInput toMsg =
    Html.Events.on "input" (Decode.andThen (floatDecoder toMsg) Html.Events.targetValue)


floatDecoder : (Float -> msg) -> String -> Decoder msg
floatDecoder toMsg text =
    case String.toFloat (String.trim text) of
        Just n ->
            Decode.succeed (toMsg n)

        Nothing ->
            Decode.fail "not a number"



-- BADGE, KBD, PROGRESS


{-| An option of a [`badge`](#badge): color, size, `outline`, `soft`, `dash`, `ghost` and `joinItem`.
-}
type alias BadgeOption msg =
    Option { color : (), size : (), outline : (), soft : (), dash : (), ghost : (), joinItem : () } msg


{-| A small label, for a count or a status.
-}
badge : List (BadgeOption msg) -> List (Html msg) -> Html msg
badge options children =
    H.span (render "badge" options []) children


{-| An option of a [`kbd`](#kbd): size.
-}
type alias KbdOption msg =
    Option { size : () } msg


{-| A key of the keyboard.
-}
kbd : List (KbdOption msg) -> List (Html msg) -> Html msg
kbd options children =
    H.kbd (render "kbd" options []) children


{-| An option of a [`progress`](#progress): color.
-}
type alias ProgressOption msg =
    Option { color : () } msg


{-| A progress bar, filled `value` out of `max`.
-}
progress : List (ProgressOption msg) -> { value : Float, max : Float } -> Html msg
progress options config =
    H.progress
        (render "progress"
            options
            [ A.value (String.fromFloat config.value)
            , A.max config.max
            ]
        )
        []



-- CARD


{-| An option of a [`card`](#card): size, `bordered`, `dash` and `side`.
-}
type alias CardOption msg =
    Option { size : (), bordered : (), dash : (), side : () } msg


{-| A card. Put a [`cardBody`](#cardBody) inside.
-}
card : List (CardOption msg) -> List (Html msg) -> Html msg
card options children =
    H.div (render "card" options []) children


{-| The padded content of a card.
-}
cardBody : List (Html msg) -> Html msg
cardBody children =
    H.div [ A.class "card-body" ] children


{-| The title in the body of a card.
-}
cardTitle : List (Html msg) -> Html msg
cardTitle children =
    H.h2 [ A.class "card-title" ] children


{-| The row of buttons at the end of a card body.
-}
cardActions : List (Html msg) -> Html msg
cardActions children =
    H.div [ A.class "card-actions" ] children



-- JOIN


{-| An option of a [`join`](#join): `vertical`.
-}
type alias JoinOption msg =
    Option { vertical : () } msg


{-| A group whose items blend into one control. Give each item
[`joinItem`](#joinItem).

    Ui.join []
        [ Ui.button [ Ui.joinItem ] [ H.text "-" ]
        , Ui.button [ Ui.joinItem ] [ H.text "+" ]
        ]

-}
join : List (JoinOption msg) -> List (Html msg) -> Html msg
join options children =
    H.div (render "join" options []) children
