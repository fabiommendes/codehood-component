module Codehood.Url exposing (Url, fromString, toString)

{-| A validated `http` or `https` URL.

`Codehood.Html.Attributes.href` accepts only this type, so a component cannot
point a link at `javascript:`, `data:` or any other scheme.

@docs Url, fromString, toString

-}


{-| A URL known to use the `http` or `https` scheme.
-}
type Url
    = Url String


{-| Parse a string into a `Url`, or `Nothing` if it is not a plain `http(s)` URL.

The parser is strict on purpose:

  - the input may only hold printable ASCII, without spaces, control
    characters, backslashes, quotes, `<`, `>` or backticks (percent-encode
    them);
  - the scheme must be exactly `http` or `https` followed by `://`, in any
    letter case, and is normalized to lower case;
  - the authority needs a host made of letters, digits, `.` and `-`, and may
    have a numeric port; credentials (`user@host`) are rejected;
  - relative and protocol-relative URLs (`//host`) are rejected.

The host is normalized to lower case.

    fromString "HTTPS://Example.com/a?b=1" |> Maybe.map toString
    --> Just "https://example.com/a?b=1"

    fromString "javascript:alert(1)"
    --> Nothing

-}
fromString : String -> Maybe Url
fromString raw =
    if String.isEmpty raw || not (String.all isAllowedChar raw) then
        Nothing

    else
        splitScheme raw
            |> Maybe.andThen
                (\( scheme, rest ) ->
                    let
                        authority : String
                        authority =
                            String.fromList (takeWhileNot [ '/', '?', '#' ] (String.toList rest))

                        tail : String
                        tail =
                            String.dropLeft (String.length authority) rest
                    in
                    if isValidAuthority authority then
                        Just (Url (scheme ++ "://" ++ String.toLower authority ++ tail))

                    else
                        Nothing
                )


{-| The normalized URL as a string, safe to put in an `href`.
-}
toString : Url -> String
toString (Url s) =
    s


splitScheme : String -> Maybe ( String, String )
splitScheme raw =
    let
        lower : String
        lower =
            String.toLower raw
    in
    if String.startsWith "https://" lower then
        Just ( "https", String.dropLeft 8 raw )

    else if String.startsWith "http://" lower then
        Just ( "http", String.dropLeft 7 raw )

    else
        Nothing


takeWhileNot : List Char -> List Char -> List Char
takeWhileNot stops chars =
    case chars of
        [] ->
            []

        c :: rest ->
            if List.member c stops then
                []

            else
                c :: takeWhileNot stops rest


isAllowedChar : Char -> Bool
isAllowedChar c =
    let
        code : Int
        code =
            Char.toCode c
    in
    code > 0x20 && code < 0x7F && not (List.member c [ '\\', '"', '<', '>', '`' ])


isValidAuthority : String -> Bool
isValidAuthority authority =
    case String.split ":" authority of
        [ host ] ->
            isValidHost host

        [ host, port_ ] ->
            isValidHost host && not (String.isEmpty port_) && String.length port_ <= 5 && String.all Char.isDigit port_

        _ ->
            False


isValidHost : String -> Bool
isValidHost host =
    not (String.isEmpty host)
        && String.all (\c -> Char.isAlphaNum c || c == '.' || c == '-') host
        && not (String.startsWith "." host)
        && not (String.startsWith "-" host)
        && not (String.contains ".." host)
