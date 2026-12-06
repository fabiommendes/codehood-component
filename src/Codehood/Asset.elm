module Codehood.Asset exposing (Asset, fromContext, toUrl, isValidName)

{-| A file the component ships with, such as an image.

An `Asset` is built with [`fromContext`](#fromContext) from the [`Context`](Codehood.Component#Context) that `element` passes to `init` and `view`, which knows
where the host page serves the component's files from. `img` and `image` accept
only an `Asset`, so a component cannot load an arbitrary URL.

@docs Asset, fromContext, toUrl, isValidName

-}

import Codehood.Internal.Context as Context exposing (Context)


{-| A file of the component, already resolved to its URL.
-}
type Asset
    = Asset String


{-| Resolve an asset by its path inside the component, or `Nothing` if the path is not safe.

    fromContext context "img/plot.png"

-}
fromContext : Context -> String -> Maybe Asset
fromContext context name =
    if isValidName name then
        Just (Asset (Context.assetBase context ++ "/" ++ name))

    else
        Nothing


{-| The URL of the asset.
-}
toUrl : Asset -> String
toUrl (Asset url) =
    url


{-| Whether a name is a safe relative path.

A name is made of `A-Z a-z 0-9 _ . / -`, starts with a letter, digit or `_`,
and has no empty, `.` or `..` segment and no `..` anywhere.

    isValidName "img/a.png" --> True

    isValidName "../a.png" --> False

-}
isValidName : String -> Bool
isValidName name =
    let
        isNameChar : Char -> Bool
        isNameChar c =
            (Char.isAlphaNum c && Char.toCode c < 128) || c == '_' || c == '.' || c == '/' || c == '-'

        isStart : Char -> Bool
        isStart c =
            (Char.isAlphaNum c && Char.toCode c < 128) || c == '_'

        isGoodSegment : String -> Bool
        isGoodSegment seg =
            not (String.isEmpty seg) && seg /= "." && seg /= ".."
    in
    (String.uncons name |> Maybe.map (Tuple.first >> isStart) |> Maybe.withDefault False)
        && String.all isNameChar name
        && not (String.contains ".." name)
        && List.all isGoodSegment (String.split "/" name)
