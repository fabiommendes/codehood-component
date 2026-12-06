module Codehood.Html exposing
    ( Html, Attribute, text
    , section, article, aside, nav, header, footer, main_, h1, h2, h3, h4, h5, h6, div, span, p, blockquote, pre, code, figure, figcaption, details, summary
    , a, em, strong, small, mark, abbr, cite, q, kbd, sub, sup, i, b, u
    , ul, ol, li, dl, dt, dd, table, caption, thead, tbody, tfoot, tr, th, td
    , fieldset, legend, button, label, select, option, optgroup, textarea, progress
    , br, hr, img, input
    )

{-| The HTML elements a component may render.

This is an allowlist. There is no `node`, no `iframe`, `script`, `style`,
`link`, `meta`, `base`, `object`, `embed`, `form`, `canvas` or custom element,
and nothing here takes a tag name as a `String`.

`Html` and `Attribute` are aliases of the types in `elm/html`, so views can be
combined with third party packages that follow the same rules.

@docs Html, Attribute, text


# Sections and text

@docs section, article, aside, nav, header, footer, main_, h1, h2, h3, h4, h5, h6, div, span, p, blockquote, pre, code, figure, figcaption, details, summary


# Inline

@docs a, em, strong, small, mark, abbr, cite, q, kbd, sub, sup, i, b, u


# Lists and tables

@docs ul, ol, li, dl, dt, dd, table, caption, thead, tbody, tfoot, tr, th, td


# Forms (without `form`)

@docs fieldset, legend, button, label, select, option, optgroup, textarea, progress


# Media and void elements

@docs br, hr, img, input

-}

import Html


{-| A piece of HTML.
-}
type alias Html msg =
    Html.Html msg


{-| An attribute of an element.
-}
type alias Attribute msg =
    Html.Attribute msg


{-| A text node. The text is escaped by the browser, never parsed as markup.
-}
text : String -> Html msg
text =
    Html.text


{-| The `<section>` element.
-}
section : List (Attribute msg) -> List (Html msg) -> Html msg
section =
    Html.section


{-| The `<article>` element.
-}
article : List (Attribute msg) -> List (Html msg) -> Html msg
article =
    Html.article


{-| The `<aside>` element.
-}
aside : List (Attribute msg) -> List (Html msg) -> Html msg
aside =
    Html.aside


{-| The `<nav>` element.
-}
nav : List (Attribute msg) -> List (Html msg) -> Html msg
nav =
    Html.nav


{-| The `<header>` element.
-}
header : List (Attribute msg) -> List (Html msg) -> Html msg
header =
    Html.header


{-| The `<footer>` element.
-}
footer : List (Attribute msg) -> List (Html msg) -> Html msg
footer =
    Html.footer


{-| The `<main>` element.
-}
main_ : List (Attribute msg) -> List (Html msg) -> Html msg
main_ =
    Html.main_


{-| The `<h1>` element.
-}
h1 : List (Attribute msg) -> List (Html msg) -> Html msg
h1 =
    Html.h1


{-| The `<h2>` element.
-}
h2 : List (Attribute msg) -> List (Html msg) -> Html msg
h2 =
    Html.h2


{-| The `<h3>` element.
-}
h3 : List (Attribute msg) -> List (Html msg) -> Html msg
h3 =
    Html.h3


{-| The `<h4>` element.
-}
h4 : List (Attribute msg) -> List (Html msg) -> Html msg
h4 =
    Html.h4


{-| The `<h5>` element.
-}
h5 : List (Attribute msg) -> List (Html msg) -> Html msg
h5 =
    Html.h5


{-| The `<h6>` element.
-}
h6 : List (Attribute msg) -> List (Html msg) -> Html msg
h6 =
    Html.h6


{-| The `<div>` element.
-}
div : List (Attribute msg) -> List (Html msg) -> Html msg
div =
    Html.div


{-| The `<span>` element.
-}
span : List (Attribute msg) -> List (Html msg) -> Html msg
span =
    Html.span


{-| The `<p>` element.
-}
p : List (Attribute msg) -> List (Html msg) -> Html msg
p =
    Html.p


{-| The `<blockquote>` element.
-}
blockquote : List (Attribute msg) -> List (Html msg) -> Html msg
blockquote =
    Html.blockquote


{-| The `<pre>` element.
-}
pre : List (Attribute msg) -> List (Html msg) -> Html msg
pre =
    Html.pre


{-| The `<code>` element.
-}
code : List (Attribute msg) -> List (Html msg) -> Html msg
code =
    Html.code


{-| The `<ul>` element.
-}
ul : List (Attribute msg) -> List (Html msg) -> Html msg
ul =
    Html.ul


{-| The `<ol>` element.
-}
ol : List (Attribute msg) -> List (Html msg) -> Html msg
ol =
    Html.ol


{-| The `<li>` element.
-}
li : List (Attribute msg) -> List (Html msg) -> Html msg
li =
    Html.li


{-| The `<dl>` element.
-}
dl : List (Attribute msg) -> List (Html msg) -> Html msg
dl =
    Html.dl


{-| The `<dt>` element.
-}
dt : List (Attribute msg) -> List (Html msg) -> Html msg
dt =
    Html.dt


{-| The `<dd>` element.
-}
dd : List (Attribute msg) -> List (Html msg) -> Html msg
dd =
    Html.dd


{-| The `<figure>` element.
-}
figure : List (Attribute msg) -> List (Html msg) -> Html msg
figure =
    Html.figure


{-| The `<figcaption>` element.
-}
figcaption : List (Attribute msg) -> List (Html msg) -> Html msg
figcaption =
    Html.figcaption


{-| The `<a>` element.
-}
a : List (Attribute msg) -> List (Html msg) -> Html msg
a =
    Html.a


{-| The `<em>` element.
-}
em : List (Attribute msg) -> List (Html msg) -> Html msg
em =
    Html.em


{-| The `<strong>` element.
-}
strong : List (Attribute msg) -> List (Html msg) -> Html msg
strong =
    Html.strong


{-| The `<small>` element.
-}
small : List (Attribute msg) -> List (Html msg) -> Html msg
small =
    Html.small


{-| The `<mark>` element.
-}
mark : List (Attribute msg) -> List (Html msg) -> Html msg
mark =
    Html.mark


{-| The `<abbr>` element.
-}
abbr : List (Attribute msg) -> List (Html msg) -> Html msg
abbr =
    Html.abbr


{-| The `<cite>` element.
-}
cite : List (Attribute msg) -> List (Html msg) -> Html msg
cite =
    Html.cite


{-| The `<q>` element.
-}
q : List (Attribute msg) -> List (Html msg) -> Html msg
q =
    Html.q


{-| The `<kbd>` element.
-}
kbd : List (Attribute msg) -> List (Html msg) -> Html msg
kbd =
    Html.kbd


{-| The `<sub>` element.
-}
sub : List (Attribute msg) -> List (Html msg) -> Html msg
sub =
    Html.sub


{-| The `<sup>` element.
-}
sup : List (Attribute msg) -> List (Html msg) -> Html msg
sup =
    Html.sup


{-| The `<i>` element.
-}
i : List (Attribute msg) -> List (Html msg) -> Html msg
i =
    Html.i


{-| The `<b>` element.
-}
b : List (Attribute msg) -> List (Html msg) -> Html msg
b =
    Html.b


{-| The `<u>` element.
-}
u : List (Attribute msg) -> List (Html msg) -> Html msg
u =
    Html.u


{-| The `<details>` element.
-}
details : List (Attribute msg) -> List (Html msg) -> Html msg
details =
    Html.details


{-| The `<summary>` element.
-}
summary : List (Attribute msg) -> List (Html msg) -> Html msg
summary =
    Html.summary


{-| The `<table>` element.
-}
table : List (Attribute msg) -> List (Html msg) -> Html msg
table =
    Html.table


{-| The `<caption>` element.
-}
caption : List (Attribute msg) -> List (Html msg) -> Html msg
caption =
    Html.caption


{-| The `<thead>` element.
-}
thead : List (Attribute msg) -> List (Html msg) -> Html msg
thead =
    Html.thead


{-| The `<tbody>` element.
-}
tbody : List (Attribute msg) -> List (Html msg) -> Html msg
tbody =
    Html.tbody


{-| The `<tfoot>` element.
-}
tfoot : List (Attribute msg) -> List (Html msg) -> Html msg
tfoot =
    Html.tfoot


{-| The `<tr>` element.
-}
tr : List (Attribute msg) -> List (Html msg) -> Html msg
tr =
    Html.tr


{-| The `<th>` element.
-}
th : List (Attribute msg) -> List (Html msg) -> Html msg
th =
    Html.th


{-| The `<td>` element.
-}
td : List (Attribute msg) -> List (Html msg) -> Html msg
td =
    Html.td


{-| The `<fieldset>` element.
-}
fieldset : List (Attribute msg) -> List (Html msg) -> Html msg
fieldset =
    Html.fieldset


{-| The `<legend>` element.
-}
legend : List (Attribute msg) -> List (Html msg) -> Html msg
legend =
    Html.legend


{-| The `<button>` element.
-}
button : List (Attribute msg) -> List (Html msg) -> Html msg
button =
    Html.button


{-| The `<label>` element.
-}
label : List (Attribute msg) -> List (Html msg) -> Html msg
label =
    Html.label


{-| The `<select>` element.
-}
select : List (Attribute msg) -> List (Html msg) -> Html msg
select =
    Html.select


{-| The `<option>` element.
-}
option : List (Attribute msg) -> List (Html msg) -> Html msg
option =
    Html.option


{-| The `<optgroup>` element.
-}
optgroup : List (Attribute msg) -> List (Html msg) -> Html msg
optgroup =
    Html.optgroup


{-| The `<textarea>` element.
-}
textarea : List (Attribute msg) -> List (Html msg) -> Html msg
textarea =
    Html.textarea


{-| The `<progress>` element.
-}
progress : List (Attribute msg) -> List (Html msg) -> Html msg
progress =
    Html.progress


{-| The `<br>` element.
-}
br : List (Attribute msg) -> List (Html msg) -> Html msg
br =
    Html.br


{-| The `<hr>` element.
-}
hr : List (Attribute msg) -> List (Html msg) -> Html msg
hr =
    Html.hr


{-| The `<img>` element. An `<img>` takes its source from `Codehood.Html.Attributes.src`, which needs an `Asset`.
-}
img : List (Attribute msg) -> List (Html msg) -> Html msg
img =
    Html.img


{-| The `<input>` element. Its `type` comes from `Codehood.Html.Attributes.type_`.
-}
input : List (Attribute msg) -> List (Html msg) -> Html msg
input =
    Html.input
