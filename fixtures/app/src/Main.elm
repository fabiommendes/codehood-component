module Main exposing (main)

import Codehood.Asset as Asset
import Codehood.Component as Component
import Codehood.Html as H exposing (Html)
import Codehood.Html.Attributes as A
import Codehood.Html.Events as E
import Codehood.Style as Style
import Codehood.Svg as S
import Codehood.Svg.Attributes as SA
import Codehood.Url as Url
import Json.Decode as Decode


type alias Model =
    { count : Int, t : Float }


type Msg
    = Clicked
    | Tick Float


main : Component.Program Model Msg
main =
    Component.element
        { flags = Decode.succeed ()
        , init = \_ () -> ( { count = 0, t = 0 }, Cmd.none )
        , update =
            \msg model ->
                case msg of
                    Clicked ->
                        ( { model | count = model.count + 1 }, Cmd.none )

                    Tick dt ->
                        ( { model | t = model.t + dt }, Cmd.none )
        , view = view
        , subscriptions = \_ -> Component.onAnimationFrameDelta Tick
        }


view : Component.Context -> Model -> Html Msg
view context model =
    let
        gradient : S.Ref
        gradient =
            S.ref "grad"
    in
    H.div [ A.class "demo", A.style Style.Padding "8px" ]
        [ H.button [ E.onClick Clicked ] [ H.text (String.fromInt model.count) ]
        , H.input [ A.type_ A.RangeInput, A.min 0, A.max 10, A.step 1, E.onInput (\_ -> Clicked) ] []
        , case Url.fromString "https://example.com" of
            Just url ->
                H.a [ A.href url ] [ H.text "link" ]

            Nothing ->
                H.text ""
        , case Asset.fromContext context "img/a.png" of
            Just asset ->
                H.img [ A.src asset, A.alt "a" ] []

            Nothing ->
                H.text ""
        , S.svg [ SA.viewBox "0 0 100 100", SA.width "100" ]
            [ S.defs []
                [ S.linearGradient gradient [] [ S.stop [ SA.offset "0", SA.stopColor "#336" ] [] ] ]
            , S.rect [ SA.x "0", SA.y "0", SA.width "50", SA.height "50", SA.fill (SA.refPaint gradient) ] []
            , S.circle [ SA.cx (String.fromFloat model.t), SA.cy "50", SA.r "5", SA.fill (SA.color "red") ] []
            , S.foreignObject [] [ H.text "html inside svg" ]
            ]
        ]
