module Codehood.Internal.Context exposing (Context, assetBase, fromAssetBase)

{-| Not part of the public API: this module is not exposed by the package, so
instructor code cannot build a `Context` of its own.

@docs Context, assetBase, fromAssetBase

-}

import Codehood.Url as Url


{-| What the host page tells a component about its surroundings.
-}
type Context
    = Context { assetBase : String }


{-| Build a context from the asset base the host wrapper passes in the flags.

The base is either an absolute path (`/assets/abc`) or an `http(s)` URL. Trailing
slashes are dropped.

-}
fromAssetBase : String -> Maybe Context
fromAssetBase raw =
    let
        base : String
        base =
            dropTrailingSlashes raw

        isSafePath : Bool
        isSafePath =
            String.startsWith "/" raw
                && not (String.startsWith "//" raw)
                && (Url.fromString ("http://h" ++ base) /= Nothing)

        isSafeUrl : Bool
        isSafeUrl =
            Url.fromString base /= Nothing
    in
    if isSafePath || isSafeUrl then
        Just (Context { assetBase = base })

    else
        Nothing


{-| The base every asset name is resolved against, without a trailing slash.
-}
assetBase : Context -> String
assetBase (Context c) =
    c.assetBase


dropTrailingSlashes : String -> String
dropTrailingSlashes s =
    if String.endsWith "/" s then
        dropTrailingSlashes (String.dropRight 1 s)

    else
        s
