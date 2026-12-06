module Codehood.Component exposing
    ( Program, State, Context, element
    , onAnimationFrame, onAnimationFrameDelta, onResize
    )

{-| The entry point of a component: a program in The Elm Architecture that the
Codehood page mounts inside a shadow root.

    main : Program Model Msg
    main =
        Codehood.Component.element
            { flags = Json.Decode.succeed ()
            , init = \_ () -> ( 0, Cmd.none )
            , update = \_ n -> ( n + 1, Cmd.none )
            , view = \_ n -> Codehood.Html.text (String.fromInt n)
            , subscriptions = \_ -> Sub.none
            }


# Programs

@docs Program, State, Context, element


# Time and size

A component cannot import `Browser`, so the subscriptions it needs are here.

@docs onAnimationFrame, onAnimationFrameDelta, onResize


# Flags

The generated wrapper starts the program with this JSON, and nothing else:

    { "assetBase": "/assets/3f9a", "flags": <any JSON> }

`assetBase` is an absolute path or an `http(s)` URL where the files of the
component are served. `flags` is optional and goes through the `flags` decoder
of the component (use `Json.Decode.succeed ()` when there are none). If the JSON
is malformed, or the decoder fails, the component shows a short error message
and does nothing else.

-}

import Browser
import Browser.Events
import Codehood.Html as Html exposing (Html)
import Codehood.Internal.Context as Internal
import Json.Decode as Decode exposing (Decoder)
import Json.Encode as Encode
import Time


{-| What the host page tells the component: today, where its assets are served from.

`element` hands it to `init` and `view` as their first argument. To get an
[`Asset`](Codehood.Asset#Asset) for `img` or `image`, pass it to
[`Codehood.Asset.fromContext`](Codehood.Asset#fromContext) with the path of the
file inside the component:

    view context model =
        case Codehood.Asset.fromContext context "img/plot.png" of
            Just asset ->
                Codehood.Html.img [ Codehood.Html.Attributes.src asset ] []

            Nothing ->
                Codehood.Html.text "bad asset path"

-}
type alias Context =
    Internal.Context


{-| The state of a running component: the model of the author, or the reason it
failed to start. Opaque.
-}
type State model
    = Failed String
    | Running Context model


{-| A component program. The flags are always the JSON described above.
-}
type alias Program model msg =
    Platform.Program Decode.Value (State model) msg


{-| Create a component.

  - `flags` decodes the author's own flags.
  - `init`, `update` and `subscriptions` are as in `Browser.element`.
  - `view` also gets the [`Context`](#Context).

-}
element :
    { flags : Decoder flags
    , init : Context -> flags -> ( model, Cmd msg )
    , update : msg -> model -> ( model, Cmd msg )
    , view : Context -> model -> Html msg
    , subscriptions : model -> Sub msg
    }
    -> Program model msg
element config =
    Browser.element
        { init = init config.flags config.init
        , update = update config.update
        , view = view config.view
        , subscriptions = subscriptions config.subscriptions
        }


init :
    Decoder flags
    -> (Context -> flags -> ( model, Cmd msg ))
    -> Decode.Value
    -> ( State model, Cmd msg )
init flagsDecoder userInit raw =
    case Decode.decodeValue (envelope flagsDecoder) raw of
        Err err ->
            ( Failed (Decode.errorToString err), Cmd.none )

        Ok ( base, flags ) ->
            case Internal.fromAssetBase base of
                Nothing ->
                    ( Failed "the asset base is not an absolute path or an http(s) URL", Cmd.none )

                Just context ->
                    userInit context flags
                        |> Tuple.mapFirst (Running context)


envelope : Decoder flags -> Decoder ( String, flags )
envelope flagsDecoder =
    Decode.map2 Tuple.pair
        (Decode.field "assetBase" Decode.string)
        (Decode.oneOf [ Decode.field "flags" Decode.value, Decode.succeed Encode.null ]
            |> Decode.andThen
                (\raw ->
                    case Decode.decodeValue flagsDecoder raw of
                        Ok flags ->
                            Decode.succeed flags

                        Err err ->
                            Decode.fail (Decode.errorToString err)
                )
        )


update : (msg -> model -> ( model, Cmd msg )) -> msg -> State model -> ( State model, Cmd msg )
update userUpdate msg state =
    case state of
        Failed _ ->
            ( state, Cmd.none )

        Running context model ->
            userUpdate msg model
                |> Tuple.mapFirst (Running context)


view : (Context -> model -> Html msg) -> State model -> Html msg
view userView state =
    case state of
        Failed reason ->
            Html.div [] [ Html.text ("This component could not start: " ++ reason) ]

        Running context model ->
            userView context model


subscriptions : (model -> Sub msg) -> State model -> Sub msg
subscriptions userSubscriptions state =
    case state of
        Failed _ ->
            Sub.none

        Running _ model ->
            userSubscriptions model


{-| A message on every animation frame, with the time in milliseconds since the
epoch.
-}
onAnimationFrame : (Float -> msg) -> Sub msg
onAnimationFrame toMsg =
    Browser.Events.onAnimationFrame (Time.posixToMillis >> toFloat >> toMsg)


{-| A message on every animation frame, with the milliseconds since the previous frame.
-}
onAnimationFrameDelta : (Float -> msg) -> Sub msg
onAnimationFrameDelta =
    Browser.Events.onAnimationFrameDelta


{-| A message when the browser window is resized, with its new width and height.
-}
onResize : (Int -> Int -> msg) -> Sub msg
onResize =
    Browser.Events.onResize
