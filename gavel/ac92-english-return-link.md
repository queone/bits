# AC92 Translated Pages Show An English Link Back To The Original

## Summary

Every page's footer reads `All entries | Español`. `Español` opens the page through Google's
translation proxy at `que-one.translate.goog`. That proxy keeps every site link inside the proxy,
so a reader on a Spanish page has no plain way back to English. After this change, a page opened
through the proxy shows `English` in that footer spot, and it opens the same page on `que.one`.
Pages on `que.one` itself look and work as they do now.

## Known Solutions

The standard problem is a language switcher on a machine-translated site. Leading solutions are
real per-language pages, such as with the `jekyll-polyglot` plugin; Google's embedded Website
Translator widget, closed to new sites since 2019; and a link to a translation proxy, which this
site uses. A plain static `English` link fails: the proxy rewrites every `que.one` link in the
served HTML to a proxied one. The fetched proxy page shows that it keeps the site's inline scripts
and leaves text inside scripts unchanged. So the fix is a short inline script. When the host ends in
`.translate.goog`, it relabels the footer link `English` and points it at `https://que.one` plus
the page's path, `location.pathname`, which the proxy keeps. It also marks the label
`translate="no"` so the proxy does not translate it. The script changes only the link's label and `href`, and adds no click handler, so
the browser's own link does the navigation. This fits because it keeps the current proxy, adds no
dependency, and changes only what the footer shows.

## In Scope

- `_layouts/default.html`: give the `Español` footer link an `id`, and add the inline script after
  the footer paragraph.

## Out Of Scope

- Real Spanish pages, other languages, and a language picker.
- The proxy's own top bar and its menu.
- A click handler. If AT3 shows the proxy's scripts rewrite the new `href`, a follow-up adds one.

## Acceptance Tests

**AT1** [Automated] [Pre-release gate] — `./build.sh` passes, and each of
`rg -F 'location.hostname'`, `rg -F "'translate', 'no'"`, and `rg -F "'https://que.one' + location.pathname"`
finds exactly one line in `_layouts/default.html`.

**AT2** [Manual] [Post-release verification] — On `https://que.one/about.html`, the footer reads
`All entries | Español`, and `Español` opens the Spanish proxy page.

**AT3** [Manual] [Post-release verification] — On that page, once the body text shows in Spanish,
the footer shows `English`, untranslated; clicking it opens `https://que.one/about.html`.

**AT4** [Manual] [Post-release verification] — On the Spanish page of a section index, such as
`/life/`, `English` opens `https://que.one/life/`.

## Status

`IN PROGRESS` — approved. The script counts as display behavior under the page-script rule.
Built and reviewed; AT2 to AT4 wait for release.
