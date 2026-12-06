module Codehood.Style exposing (Property(..), style, Token(..), themed, tokenVar, isSafeValue)

{-| Typed inline styles.

CSS properties come from a fixed list and values are checked, so a style can
neither load a resource (`url(...)`, `image-set(...)`) nor smuggle in another
declaration. Colors and sizes are plain strings such as `"#336"`, `"12px"`,
`"rgb(1, 2, 3)"` or `"calc(100% - 4px)"`.

There is no free `var(...)`: the colors and radii of the page theme come as
[`Token`](#Token)s, so a component follows the light and dark themes of the
page without being able to read any other custom property.

@docs Property, style


# Theme

@docs Token, themed, tokenVar


# Checking values

@docs isSafeValue

-}

import Html exposing (Attribute)
import Html.Attributes


{-| A CSS property an inline style may set.
-}
type Property
    = Color
    | BackgroundColor
    | Opacity
    | FontSize
    | FontWeight
    | FontStyle
    | FontFamily
    | TextAlign
    | TextDecoration
    | TextTransform
    | LineHeight
    | LetterSpacing
    | WhiteSpace
    | VerticalAlign
    | TextShadow
    | Margin
    | MarginTop
    | MarginRight
    | MarginBottom
    | MarginLeft
    | Padding
    | PaddingTop
    | PaddingRight
    | PaddingBottom
    | PaddingLeft
    | Border
    | BorderTop
    | BorderRight
    | BorderBottom
    | BorderLeft
    | BorderColor
    | BorderWidth
    | BorderStyle
    | BorderRadius
    | BoxShadow
    | BoxSizing
    | Outline
    | Width
    | Height
    | MinWidth
    | MaxWidth
    | MinHeight
    | MaxHeight
    | Display
    | Position
    | Top
    | Right
    | Bottom
    | Left
    | ZIndex
    | Overflow
    | OverflowX
    | OverflowY
    | Visibility
    | Flex
    | FlexDirection
    | FlexWrap
    | FlexGrow
    | FlexShrink
    | FlexBasis
    | JustifyContent
    | AlignItems
    | AlignSelf
    | AlignContent
    | Gap
    | RowGap
    | ColumnGap
    | GridTemplateColumns
    | GridTemplateRows
    | GridColumn
    | GridRow
    | Transform
    | TransformOrigin
    | Transition
    | ObjectFit
    | AspectRatio
    | Cursor
    | UserSelect
    | PointerEvents


{-| An inline style declaration.

A value that fails [`isSafeValue`](#isSafeValue) makes the attribute a no-op,
so the declaration is dropped instead of reaching the browser.

    style Color "red"

-}
style : Property -> String -> Attribute msg
style property value =
    if isSafeValue value then
        Html.Attributes.style (propertyName property) value

    else
        Html.Attributes.class ""


{-| A color or radius of the page theme.

The `...Content` colors are the ones to use for text on top of the plain color:
`PrimaryContent` on `Primary`, `BaseContent` on `Base100`, `Base200` and
`Base300`.

-}
type Token
    = Primary
    | PrimaryContent
    | Secondary
    | SecondaryContent
    | Accent
    | AccentContent
    | Neutral
    | NeutralContent
    | Base100
    | Base200
    | Base300
    | BaseContent
    | Info
    | InfoContent
    | Success
    | SuccessContent
    | Warning
    | WarningContent
    | Error
    | ErrorContent
    | RadiusField
    | RadiusBox
    | RadiusSelector


{-| An inline style whose value is a theme token.

    themed BackgroundColor Base200

-}
themed : Property -> Token -> Attribute msg
themed property token =
    Html.Attributes.style (propertyName property) (tokenVar token)


{-| The CSS value of a token, `var(--color-primary)` for `Primary`.

It is meant for [`Codehood.Svg.Attributes.themeColor`](Codehood.Svg.Attributes#themeColor).
[`isSafeValue`](#isSafeValue) refuses it, so it cannot be put in a free-form value.

-}
tokenVar : Token -> String
tokenVar token =
    "var(--" ++ tokenName token ++ ")"


tokenName : Token -> String
tokenName token =
    case token of
        Primary ->
            "color-primary"

        PrimaryContent ->
            "color-primary-content"

        Secondary ->
            "color-secondary"

        SecondaryContent ->
            "color-secondary-content"

        Accent ->
            "color-accent"

        AccentContent ->
            "color-accent-content"

        Neutral ->
            "color-neutral"

        NeutralContent ->
            "color-neutral-content"

        Base100 ->
            "color-base-100"

        Base200 ->
            "color-base-200"

        Base300 ->
            "color-base-300"

        BaseContent ->
            "color-base-content"

        Info ->
            "color-info"

        InfoContent ->
            "color-info-content"

        Success ->
            "color-success"

        SuccessContent ->
            "color-success-content"

        Warning ->
            "color-warning"

        WarningContent ->
            "color-warning-content"

        Error ->
            "color-error"

        ErrorContent ->
            "color-error-content"

        RadiusField ->
            "radius-field"

        RadiusBox ->
            "radius-box"

        RadiusSelector ->
            "radius-selector"


{-| Whether a CSS value is safe to apply.

A safe value is non-empty, at most 200 characters, and made only of ASCII
letters, digits, spaces and `# % . , ( ) + - _ / * !`. It must not contain a
comment opener, nor any of `url`, `image`, `expression`, `element(`,
`cross-fade`, `paint(`, `src(`, `var(`, `javascript`, `behavior` or `binding` (ignoring
case and spaces). Backslashes, `@`, `;`, `:`, braces and quotes never pass.

    isSafeValue "12px" --> True

    isSafeValue "url(http://evil)" --> False

-}
isSafeValue : String -> Bool
isSafeValue value =
    let
        squeezed : String
        squeezed =
            value |> String.toLower |> String.filter (\c -> c /= ' ')
    in
    not (String.isEmpty (String.trim value))
        && String.length value
        <= 200
        && String.all isValueChar value
        && not (String.contains "/*" value)
        && not (List.any (\word -> String.contains word squeezed) forbiddenWords)


{-| Substrings that make a value unsafe, matched after lowercasing and removing spaces.
-}
forbiddenWords : List String
forbiddenWords =
    [ "url", "image", "expression", "element(", "cross-fade", "paint(", "src(", "var(", "javascript", "behavior", "binding" ]


isValueChar : Char -> Bool
isValueChar c =
    (Char.isAlphaNum c && Char.toCode c < 128) || String.contains (String.fromChar c) " #%.,()+-_/*!"


propertyName : Property -> String
propertyName property =
    case property of
        Color ->
            "color"

        BackgroundColor ->
            "background-color"

        Opacity ->
            "opacity"

        FontSize ->
            "font-size"

        FontWeight ->
            "font-weight"

        FontStyle ->
            "font-style"

        FontFamily ->
            "font-family"

        TextAlign ->
            "text-align"

        TextDecoration ->
            "text-decoration"

        TextTransform ->
            "text-transform"

        LineHeight ->
            "line-height"

        LetterSpacing ->
            "letter-spacing"

        WhiteSpace ->
            "white-space"

        VerticalAlign ->
            "vertical-align"

        TextShadow ->
            "text-shadow"

        Margin ->
            "margin"

        MarginTop ->
            "margin-top"

        MarginRight ->
            "margin-right"

        MarginBottom ->
            "margin-bottom"

        MarginLeft ->
            "margin-left"

        Padding ->
            "padding"

        PaddingTop ->
            "padding-top"

        PaddingRight ->
            "padding-right"

        PaddingBottom ->
            "padding-bottom"

        PaddingLeft ->
            "padding-left"

        Border ->
            "border"

        BorderTop ->
            "border-top"

        BorderRight ->
            "border-right"

        BorderBottom ->
            "border-bottom"

        BorderLeft ->
            "border-left"

        BorderColor ->
            "border-color"

        BorderWidth ->
            "border-width"

        BorderStyle ->
            "border-style"

        BorderRadius ->
            "border-radius"

        BoxShadow ->
            "box-shadow"

        BoxSizing ->
            "box-sizing"

        Outline ->
            "outline"

        Width ->
            "width"

        Height ->
            "height"

        MinWidth ->
            "min-width"

        MaxWidth ->
            "max-width"

        MinHeight ->
            "min-height"

        MaxHeight ->
            "max-height"

        Display ->
            "display"

        Position ->
            "position"

        Top ->
            "top"

        Right ->
            "right"

        Bottom ->
            "bottom"

        Left ->
            "left"

        ZIndex ->
            "z-index"

        Overflow ->
            "overflow"

        OverflowX ->
            "overflow-x"

        OverflowY ->
            "overflow-y"

        Visibility ->
            "visibility"

        Flex ->
            "flex"

        FlexDirection ->
            "flex-direction"

        FlexWrap ->
            "flex-wrap"

        FlexGrow ->
            "flex-grow"

        FlexShrink ->
            "flex-shrink"

        FlexBasis ->
            "flex-basis"

        JustifyContent ->
            "justify-content"

        AlignItems ->
            "align-items"

        AlignSelf ->
            "align-self"

        AlignContent ->
            "align-content"

        Gap ->
            "gap"

        RowGap ->
            "row-gap"

        ColumnGap ->
            "column-gap"

        GridTemplateColumns ->
            "grid-template-columns"

        GridTemplateRows ->
            "grid-template-rows"

        GridColumn ->
            "grid-column"

        GridRow ->
            "grid-row"

        Transform ->
            "transform"

        TransformOrigin ->
            "transform-origin"

        Transition ->
            "transition"

        ObjectFit ->
            "object-fit"

        AspectRatio ->
            "aspect-ratio"

        Cursor ->
            "cursor"

        UserSelect ->
            "user-select"

        PointerEvents ->
            "pointer-events"
