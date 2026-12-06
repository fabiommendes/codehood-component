module UiTests exposing (suite)

import Codehood.Html as H
import Codehood.Html.Attributes as A
import Codehood.Style as Style
import Codehood.Svg as S
import Codehood.Svg.Attributes as SA
import Svg.Attributes
import Codehood.Ui as Ui
import Expect
import Test exposing (Test, describe, test)
import Test.Html.Event as Event
import Test.Html.Query as Query
import Test.Html.Selector as Selector


type Msg
    = Clicked
    | Number Float
    | Text String
    | Checked Bool
    | Picked String


suite : Test
suite =
    describe "Codehood.Ui"
        [ classTests
        , controlTests
        , eventTests
        , themeTests
        ]


classCase : String -> H.Html Msg -> Test
classCase expected html =
    test expected <|
        \_ ->
            html
                |> Query.fromHtml
                |> Query.has [ Selector.attribute (A.class expected) ]


classTests : Test
classTests =
    describe "classes"
        [ classCase "btn" (Ui.button [] [])
        , classCase "btn btn-primary btn-sm btn-outline" (Ui.button [ Ui.primary, Ui.small, Ui.outline ] [])
        , describe "every color"
            (List.map2 (\name option -> classCase ("badge badge-" ++ name) (Ui.badge [ option ] []))
                [ "neutral", "primary", "secondary", "accent", "info", "success", "warning", "error" ]
                [ Ui.neutral, Ui.primary, Ui.secondary, Ui.accent, Ui.info, Ui.success, Ui.warning, Ui.error ]
            )
        , describe "every size"
            (List.map2 (\name option -> classCase ("kbd kbd-" ++ name) (Ui.kbd [ option ] []))
                [ "xs", "sm", "md", "lg", "xl" ]
                [ Ui.extraSmall, Ui.small, Ui.medium, Ui.large, Ui.extraLarge ]
            )
        , describe "every button look and shape"
            (List.map2 (\name option -> classCase ("btn btn-" ++ name) (Ui.button [ option ] []))
                [ "outline", "ghost", "soft", "dash", "link", "active", "square", "circle", "wide", "block" ]
                [ Ui.outline, Ui.ghost, Ui.soft, Ui.dash, Ui.link, Ui.active, Ui.square, Ui.circle, Ui.wide, Ui.block ]
            )
        , describe "badge looks"
            (List.map2 (\name option -> classCase ("badge badge-" ++ name) (Ui.badge [ option ] []))
                [ "outline", "soft", "dash", "ghost" ]
                [ Ui.outline, Ui.soft, Ui.dash, Ui.ghost ]
            )
        , describe "the prefix follows the control"
            [ classCase "select select-error select-lg" (Ui.select [ Ui.error, Ui.large ] { selected = "", onSelect = Picked, choices = [] })
            , classCase "range range-accent range-xs" (Ui.range [ Ui.accent, Ui.extraSmall ] { min = 0, max = 1, step = 1, value = 0, onInput = Number })
            , classCase "toggle toggle-success" (Ui.toggle [ Ui.success ] { checked = False, onCheck = Checked })
            , classCase "checkbox checkbox-info" (Ui.checkbox [ Ui.info ] { checked = False, onCheck = Checked })
            , classCase "radio radio-secondary" (Ui.radio [ Ui.secondary ] { checked = False, onSelect = Clicked })
            , classCase "input input-ghost input-sm" (Ui.textInput [ Ui.ghost, Ui.small ] { value = "", onInput = Text })
            , classCase "input input-primary" (Ui.numberInput [ Ui.primary ] { min = 0, max = 1, step = 1, value = 0, onInput = Number })
            , classCase "progress progress-warning" (Ui.progress [ Ui.warning ] { value = 1, max = 2 })
            ]
        , describe "cards and joins"
            [ classCase "card card-border card-sm card-side card-dash" (Ui.card [ Ui.bordered, Ui.small, Ui.side, Ui.dash ] [])
            , classCase "card-body" (Ui.cardBody [])
            , classCase "card-title" (Ui.cardTitle [])
            , classCase "card-actions" (Ui.cardActions [])
            , classCase "join join-vertical" (Ui.join [ Ui.vertical ] [])
            , classCase "btn join-item" (Ui.button [ Ui.joinItem ] [])
            ]
        ]


controlTests : Test
controlTests =
    describe "elements"
        [ test "button" <| \_ -> Ui.button [] [] |> Query.fromHtml |> Query.has [ Selector.tag "button" ]
        , test "the range carries its numbers" <|
            \_ ->
                Ui.range [] { min = 1, max = 30, step = 2, value = 4, onInput = Number }
                    |> Query.fromHtml
                    |> Query.has
                        [ Selector.tag "input"
                        , Selector.attribute (A.type_ A.RangeInput)
                        , Selector.attribute (A.min 1)
                        , Selector.attribute (A.max 30)
                        , Selector.attribute (A.step 2)
                        , Selector.attribute (A.value "4")
                        ]
        , test "the number input is a number input" <|
            \_ ->
                Ui.numberInput [] { min = 0, max = 9, step = 1, value = 3, onInput = Number }
                    |> Query.fromHtml
                    |> Query.has [ Selector.attribute (A.type_ A.NumberInput) ]
        , test "the select marks its selected choice" <|
            \_ ->
                Ui.select []
                    { selected = "b"
                    , onSelect = Picked
                    , choices = [ { value = "a", label = "A" }, { value = "b", label = "B" } ]
                    }
                    |> Query.fromHtml
                    |> Query.find [ Selector.tag "option", Selector.attribute (A.selected True) ]
                    |> Query.has [ Selector.text "B" ]
        , test "progress carries value and max" <|
            \_ ->
                Ui.progress [] { value = 3, max = 10 }
                    |> Query.fromHtml
                    |> Query.has [ Selector.attribute (A.value "3"), Selector.attribute (A.max 10) ]
        , test "the options that are attributes reach the element" <|
            \_ ->
                Ui.button [ Ui.disabled True, Ui.ariaLabel "go", Ui.title "Go", Ui.attr (A.id "x") ] []
                    |> Query.fromHtml
                    |> Query.has
                        [ Selector.disabled True
                        , Selector.attribute (A.ariaLabel "go")
                        , Selector.attribute (A.title "Go")
                        , Selector.id "x"
                        ]
        ]


eventTests : Test
eventTests =
    describe "events"
        [ test "a click" <|
            \_ ->
                Ui.button [ Ui.onClick Clicked ] []
                    |> Query.fromHtml
                    |> Event.simulate Event.click
                    |> Event.expect Clicked
        , test "a range sends a Float" <|
            \_ ->
                Ui.range [] { min = 0, max = 10, step = 0.5, value = 1, onInput = Number }
                    |> Query.fromHtml
                    |> Event.simulate (Event.input "2.5")
                    |> Event.expect (Number 2.5)
        , test "a number input ignores text that is not a number" <|
            \_ ->
                Ui.numberInput [] { min = 0, max = 10, step = 1, value = 1, onInput = Number }
                    |> Query.fromHtml
                    |> Event.simulate (Event.input "")
                    |> Event.toResult
                    |> Result.toMaybe
                    |> Expect.equal Nothing
        , test "a text input sends its text" <|
            \_ ->
                Ui.textInput [] { value = "", onInput = Text }
                    |> Query.fromHtml
                    |> Event.simulate (Event.input "hi")
                    |> Event.expect (Text "hi")
        , test "a toggle sends its state" <|
            \_ ->
                Ui.toggle [] { checked = False, onCheck = Checked }
                    |> Query.fromHtml
                    |> Event.simulate (Event.check True)
                    |> Event.expect (Checked True)
        , test "a select sends the picked value" <|
            \_ ->
                Ui.select [] { selected = "a", onSelect = Picked, choices = [] }
                    |> Query.fromHtml
                    |> Event.simulate (Event.input "b")
                    |> Event.expect (Picked "b")
        , test "a radio sends its message" <|
            \_ ->
                Ui.radio [] { checked = False, onSelect = Clicked }
                    |> Query.fromHtml
                    |> Event.simulate (Event.check True)
                    |> Event.expect Clicked
        ]


themeTests : Test
themeTests =
    describe "theme tokens"
        [ test "themed sets a custom property reference" <|
            \_ ->
                H.div [ Style.themed Style.BackgroundColor Style.Base200 ] []
                    |> Query.fromHtml
                    |> Query.has [ Selector.style "background-color" "var(--color-base-200)" ]
        , test "every token names a custom property of the theme" <|
            \_ ->
                [ Style.Primary, Style.PrimaryContent, Style.Secondary, Style.SecondaryContent, Style.Accent, Style.AccentContent, Style.Neutral, Style.NeutralContent, Style.Base100, Style.Base200, Style.Base300, Style.BaseContent, Style.Info, Style.InfoContent, Style.Success, Style.SuccessContent, Style.Warning, Style.WarningContent, Style.Error, Style.ErrorContent, Style.RadiusField, Style.RadiusBox, Style.RadiusSelector ]
                    |> List.map Style.tokenVar
                    |> Expect.equal
                        [ "var(--color-primary)", "var(--color-primary-content)", "var(--color-secondary)", "var(--color-secondary-content)", "var(--color-accent)", "var(--color-accent-content)", "var(--color-neutral)", "var(--color-neutral-content)", "var(--color-base-100)", "var(--color-base-200)", "var(--color-base-300)", "var(--color-base-content)", "var(--color-info)", "var(--color-info-content)", "var(--color-success)", "var(--color-success-content)", "var(--color-warning)", "var(--color-warning-content)", "var(--color-error)", "var(--color-error-content)", "var(--radius-field)", "var(--radius-box)", "var(--radius-selector)" ]
        , test "themeColor paints with a token" <|
            \_ ->
                S.rect [ SA.fill (SA.themeColor Style.Success) ] []
                    |> Query.fromHtml
                    |> Query.has [ Selector.attribute (Svg.Attributes.fill "var(--color-success)") ]
        , test "a free var() is not a safe value" <|
            \_ -> Style.isSafeValue "var(--color-primary)" |> Expect.equal False
        ]
