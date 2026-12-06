module Codehood.Svg.Events exposing (onClick, onDoubleClick, onMouseDown, onMouseUp, onMouseEnter, onMouseLeave, onMouseOver, onMouseOut, onInput, onCheck, onFocus, onBlur, on, preventDefaultOn, stopPropagationOn, custom, targetValue, targetChecked, keyCode)

{-| Event handlers for SVG elements. They are the same as in `Codehood.Html.Events`.

`on` takes the name of the event to listen to. It cannot create attributes or
elements, so it is safe to keep. There is no `onSubmit`, because there is no
`form`.

@docs onClick, onDoubleClick, onMouseDown, onMouseUp, onMouseEnter, onMouseLeave, onMouseOver, onMouseOut, onInput, onCheck, onFocus, onBlur, on, preventDefaultOn, stopPropagationOn, custom, targetValue, targetChecked, keyCode

-}

import Codehood.Html exposing (Attribute)
import Html.Events
import Json.Decode exposing (Decoder)


{-| A click.
-}
onClick : msg -> Attribute msg
onClick =
    Html.Events.onClick


{-| A double click.
-}
onDoubleClick : msg -> Attribute msg
onDoubleClick =
    Html.Events.onDoubleClick


{-| The mouse button goes down.
-}
onMouseDown : msg -> Attribute msg
onMouseDown =
    Html.Events.onMouseDown


{-| The mouse button goes up.
-}
onMouseUp : msg -> Attribute msg
onMouseUp =
    Html.Events.onMouseUp


{-| The pointer enters the element.
-}
onMouseEnter : msg -> Attribute msg
onMouseEnter =
    Html.Events.onMouseEnter


{-| The pointer leaves the element.
-}
onMouseLeave : msg -> Attribute msg
onMouseLeave =
    Html.Events.onMouseLeave


{-| The pointer moves over the element or a child.
-}
onMouseOver : msg -> Attribute msg
onMouseOver =
    Html.Events.onMouseOver


{-| The pointer moves out of the element or a child.
-}
onMouseOut : msg -> Attribute msg
onMouseOut =
    Html.Events.onMouseOut


{-| The value of an input changed.
-}
onInput : (String -> msg) -> Attribute msg
onInput =
    Html.Events.onInput


{-| A checkbox or radio was toggled.
-}
onCheck : (Bool -> msg) -> Attribute msg
onCheck =
    Html.Events.onCheck


{-| The element got focus.
-}
onFocus : msg -> Attribute msg
onFocus =
    Html.Events.onFocus


{-| The element lost focus.
-}
onBlur : msg -> Attribute msg
onBlur =
    Html.Events.onBlur


{-| Listen to any event and decode it into a message.
-}
on : String -> Decoder msg -> Attribute msg
on =
    Html.Events.on


{-| Like `on`, and the decoder says whether to prevent the default action.
-}
preventDefaultOn : String -> Decoder ( msg, Bool ) -> Attribute msg
preventDefaultOn =
    Html.Events.preventDefaultOn


{-| Like `on`, and the decoder says whether to stop the event from bubbling.
-}
stopPropagationOn : String -> Decoder ( msg, Bool ) -> Attribute msg
stopPropagationOn =
    Html.Events.stopPropagationOn


{-| Listen to any event with full control over propagation and default action.
-}
custom : String -> Decoder { message : msg, stopPropagation : Bool, preventDefault : Bool } -> Attribute msg
custom =
    Html.Events.custom


{-| Decode `event.target.value`.
-}
targetValue : Decoder String
targetValue =
    Html.Events.targetValue


{-| Decode `event.target.checked`.
-}
targetChecked : Decoder Bool
targetChecked =
    Html.Events.targetChecked


{-| Decode `event.keyCode`.
-}
keyCode : Decoder Int
keyCode =
    Html.Events.keyCode
