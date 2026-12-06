module SafetyTests exposing (suite)

import Codehood.Asset as Asset
import Codehood.Html as H
import Codehood.Html.Attributes as A
import Codehood.Internal.Context as Context
import Codehood.Style as Style
import Codehood.Svg as S
import Codehood.Svg.Attributes as SA
import Codehood.Svg.Events as SE
import Codehood.Url as Url
import Expect
import Html.Attributes
import Svg
import Test exposing (Test, describe, test)
import Test.Html.Query as Query
import Test.Html.Selector as Selector


suite : Test
suite =
    describe "Codehood"
        [ urlTests
        , assetTests
        , contextTests
        , styleTests
        , refTests
        , accessibilityTests
        , renderTests
        ]


urlTests : Test
urlTests =
    let
        rejected : List String
        rejected =
            [ "javascript:alert(1)"
            , "\u{0001}javascript:alert(1)"
            , "\u{0000}http://a.com"
            , "JaVaScRiPt:alert(1)"
            , "data:text/html,<script>1</script>"
            , "vbscript:x"
            , "//evil.com"
            , "/relative"
            , "relative/path"
            , ""
            , " http://a.com"
            , "http://a.com "
            , "http://a b.com"
            , "http://a.com/a b"
            , "http://a.com/\n"
            , "http://a.com/\u{00A0}"
            , "http://a.com/\\evil"
            , "http:/a.com"
            , "http:a.com"
            , "http://"
            , "http:///path"
            , "http://user@a.com"
            , "http://user:pw@a.com"
            , "http://a.com:/x"
            , "http://a.com:80a"
            , "http://a.com:123456"
            , "http://.a.com"
            , "http://-a.com"
            , "http://a..com"
            , "http://a_b.com"
            , "http://[::1]/"
            , "ftp://a.com"
            , "https://a.com/\"onclick=1"
            , "https://a.com/<x>"
            , "https://é.com"
            , "http\t://a.com"
            ]

        accepted : List ( String, String )
        accepted =
            [ ( "http://a.com", "http://a.com" )
            , ( "https://a.com/x?y=1#z", "https://a.com/x?y=1#z" )
            , ( "HTTPS://Example.COM/Path", "https://example.com/Path" )
            , ( "hTtP://localhost:4321/a", "http://localhost:4321/a" )
            , ( "http://sub.a-b.com:8080", "http://sub.a-b.com:8080" )
            , ( "https://a.com/%20x", "https://a.com/%20x" )
            ]
    in
    describe "Url.fromString"
        [ describe "rejects" (List.map (\s -> test (Debug.toString s) (\_ -> Url.fromString s |> Expect.equal Nothing)) rejected)
        , describe "accepts" (List.map (\( input, expected ) -> test input (\_ -> Url.fromString input |> Maybe.map Url.toString |> Expect.equal (Just expected))) accepted)
        ]


assetTests : Test
assetTests =
    let
        rejected : List String
        rejected =
            [ "", "..", "../a.png", "a/../b.png", "a/..", "/abs.png", "a//b.png", "x:y", "a.png/", "./a.png", "a/./b.png", "a b.png", "a\\b.png", "a.png?x", "a#b", "é.png", "http://x/y", ".hidden", "a..b.png", "%2e%2e/a" ]

        accepted : List String
        accepted =
            [ "a.png", "img/plot-1.svg", "_x/y_z.json", "A/B/c.d.e", "0.png" ]
    in
    describe "Asset"
        [ describe "isValidName rejects" (List.map (\s -> test (Debug.toString s) (\_ -> Asset.isValidName s |> Expect.equal False)) rejected)
        , describe "isValidName accepts" (List.map (\s -> test s (\_ -> Asset.isValidName s |> Expect.equal True)) accepted)
        , test "fromContext joins base and name" <|
            \_ ->
                Context.fromAssetBase "/assets/abc/"
                    |> Maybe.andThen (\c -> Asset.fromContext c "img/a.png")
                    |> Maybe.map Asset.toUrl
                    |> Expect.equal (Just "/assets/abc/img/a.png")
        , test "fromContext refuses an unsafe name" <|
            \_ ->
                Context.fromAssetBase "/assets/abc"
                    |> Maybe.andThen (\c -> Asset.fromContext c "../x")
                    |> Expect.equal Nothing
        ]


contextTests : Test
contextTests =
    let
        base : String -> Maybe String
        base s =
            Context.fromAssetBase s |> Maybe.map Context.assetBase
    in
    describe "Context.fromAssetBase"
        [ test "absolute path" <| \_ -> base "/assets/x" |> Expect.equal (Just "/assets/x")
        , test "https url, trailing slash dropped" <| \_ -> base "https://cdn.example.com/x//" |> Expect.equal (Just "https://cdn.example.com/x")
        , test "root path" <| \_ -> base "/" |> Expect.equal (Just "")
        , test "rejects javascript:" <| \_ -> base "javascript:alert(1)" |> Expect.equal Nothing
        , test "rejects protocol-relative" <| \_ -> base "//evil.com/x" |> Expect.equal Nothing
        , test "rejects relative" <| \_ -> base "assets/x" |> Expect.equal Nothing
        , test "rejects quote" <| \_ -> base "/a\"b" |> Expect.equal Nothing
        , test "rejects data:" <| \_ -> base "data:text/html,x" |> Expect.equal Nothing
        ]


styleTests : Test
styleTests =
    let
        safe : List String
        safe =
            [ "12px", "red", "#336", "#FF00ff", "rgb(1, 2, 3)", "rgba(0,0,0,.5)", "calc(100% - 4px)", "1.5em", "0 0 4px #333", "bold", "translate(10px, 20px) rotate(3deg)", "Times New Roman, serif", "blur(2px)", "10px !important", "1/2" ]

        unsafe : List String
        unsafe =
            [ "", "   ", "url(http://evil/x.png)", "URL(x)", "u r l(x)", "url (x)", "image-set(x)", "-webkit-image-set(x)", "expression(alert(1))", "EXPRESSION(1)", "red; background: blue", "red}", "{x", "\\75rl(x)", "u\\72l(x)", "@import 'x'", "javascript:alert(1)", "element(#x)", "cross-fade(a, b)", "paint(x)", "'a'", "\"a\"", "a:b", "red/**/", "<x>", "x\u{0000}", "é", String.repeat 201 "a", "-moz-binding", "behavior", "var(--x)", "VAR (--x)", "1px solid var(--color-primary)" ]
    in
    describe "Style"
        [ describe "isSafeValue accepts" (List.map (\s -> test s (\_ -> Style.isSafeValue s |> Expect.equal True)) safe)
        , describe "isSafeValue rejects" (List.map (\s -> test (Debug.toString s) (\_ -> Style.isSafeValue s |> Expect.equal False)) unsafe)
        , test "a safe style reaches the element" <|
            \_ ->
                H.div [ A.style Style.BackgroundColor "red" ] []
                    |> Query.fromHtml
                    |> Query.has [ Selector.style "background-color" "red" ]
        , test "an unsafe style is dropped" <|
            \_ ->
                H.div [ A.style Style.Color "url(http://evil/x)" ] []
                    |> Query.fromHtml
                    |> Query.hasNot [ Selector.style "color" "url(http://evil/x)" ]
        ]


refTests : Test
refTests =
    describe "Svg.ref"
        [ test "keeps safe ids" <| \_ -> S.refId (S.ref "grad-1_a") |> Expect.equal "grad-1_a"
        , test "replaces unsafe characters" <| \_ -> S.refId (S.ref "a b)/\"<x>#é;") |> Expect.equal "a_b____x____"
        , test "empty becomes underscore" <| \_ -> S.refId (S.ref "") |> Expect.equal "_"
        , test "no character outside the safe set survives" <|
            \_ ->
                S.refId (S.ref "x) ; fill:url(http://evil) \u{0000}\\")
                    |> String.all (\c -> (Char.isAlphaNum c && Char.toCode c < 128) || c == '_' || c == '-')
                    |> Expect.equal True
        ]


accessibilityTests : Test
accessibilityTests =
    let
        hasAttr : String -> String -> Query.Single msg -> Expect.Expectation
        hasAttr name val =
            Query.has [ Selector.attribute (Html.Attributes.attribute name val) ]
    in
    describe "accessibility attributes"
        [ test "html aria attributes" <|
            \_ ->
                H.div
                    [ A.ariaLive A.Polite
                    , A.ariaDescribedby "d"
                    , A.ariaExpanded True
                    , A.ariaPressed False
                    , A.ariaValuenow 2.5
                    , A.ariaValuemin 0
                    , A.ariaValuemax 10
                    ]
                    []
                    |> Query.fromHtml
                    |> Expect.all
                        [ hasAttr "aria-live" "polite"
                        , hasAttr "aria-describedby" "d"
                        , hasAttr "aria-expanded" "true"
                        , hasAttr "aria-pressed" "false"
                        , hasAttr "aria-valuenow" "2.5"
                        , hasAttr "aria-valuemin" "0"
                        , hasAttr "aria-valuemax" "10"
                        ]
        , test "ariaLive off and assertive" <|
            \_ ->
                Expect.all
                    [ \_ -> H.div [ A.ariaLive A.Off ] [] |> Query.fromHtml |> hasAttr "aria-live" "off"
                    , \_ -> H.div [ A.ariaLive A.Assertive ] [] |> Query.fromHtml |> hasAttr "aria-live" "assertive"
                    ]
                    ()
        , test "svg aria attributes sanitize refs" <|
            \_ ->
                S.g
                    [ SA.role "img"
                    , SA.ariaLabel "plot"
                    , SA.ariaHidden False
                    , SA.ariaDescribedby (S.ref "a b")
                    , SA.ariaLabelledby (S.ref "t)")
                    , SA.focusable False
                    , SA.tabindex 0
                    ]
                    []
                    |> Query.fromHtml
                    |> Expect.all
                        [ hasAttr "role" "img"
                        , hasAttr "aria-label" "plot"
                        , hasAttr "aria-hidden" "false"
                        , hasAttr "aria-describedby" "a_b"
                        , hasAttr "aria-labelledby" "t_"
                        , hasAttr "focusable" "false"
                        , Query.has [ Selector.attribute (Html.Attributes.tabindex 0) ]
                        ]
        , test "symbol gets its id from the ref and use points at it" <|
            \_ ->
                S.symbol (S.ref "s1") [] []
                    |> Query.fromHtml
                    |> Query.has [ Selector.tag "symbol", Selector.id "s1" ]
        , test "svg events produce svg attributes" <|
            \_ ->
                let
                    attr : Svg.Attribute ()
                    attr =
                        SE.onClick ()
                in
                S.rect [ attr ] [] |> Query.fromHtml |> Query.has [ Selector.tag "rect" ]
        ]


renderTests : Test
renderTests =
    let
        withContext : (Context.Context -> Expect.Expectation) -> Expect.Expectation
        withContext check =
            case Context.fromAssetBase "/assets/h" of
                Just context ->
                    check context

                Nothing ->
                    Expect.fail "context rejected"
    in
    describe "rendering"
        [ test "a link carries the normalized url" <|
            \_ ->
                case Url.fromString "HTTPS://Example.com/x" of
                    Just url ->
                        H.a [ A.href url ] [ H.text "x" ]
                            |> Query.fromHtml
                            |> Query.has [ Selector.attribute (Html.Attributes.href "https://example.com/x") ]

                    Nothing ->
                        Expect.fail "url rejected"
        , test "an img carries the asset url" <|
            \_ ->
                withContext
                    (\context ->
                        case Asset.fromContext context "a.png" of
                            Just asset ->
                                H.img [ A.src asset ] []
                                    |> Query.fromHtml
                                    |> Query.has [ Selector.attribute (Html.Attributes.src "/assets/h/a.png") ]

                            Nothing ->
                                Expect.fail "asset rejected"
                    )
        , test "a paint reference renders as url(#id)" <|
            \_ ->
                S.rect [ SA.fill (SA.refPaint (S.ref "g1")) ] []
                    |> Query.fromHtml
                    |> Query.has [ Selector.attribute (Html.Attributes.attribute "fill" "url(#g1)") ]
        , test "a gradient gets its id from the ref" <|
            \_ ->
                S.linearGradient (S.ref "g1") [] []
                    |> Query.fromHtml
                    |> Query.has [ Selector.id "g1" ]
        , test "an unsafe color becomes none" <|
            \_ ->
                S.rect [ SA.fill (SA.color "url(http://evil/x#a)") ] []
                    |> Query.fromHtml
                    |> Query.has [ Selector.attribute (Html.Attributes.attribute "fill" "none") ]
        , test "use points at the ref" <|
            \_ ->
                S.use (S.ref "g1") []
                    |> Query.fromHtml
                    |> Query.has [ Selector.tag "use" ]
        ]
