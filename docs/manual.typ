#import "../src/lib.typ"
#import "@preview/tidy:0.4.3"

#let source-files = (
  "lib.typ",
  "resume.typ",
  "coverletter.typ",
  "colors.typ",
  "icons.typ",
)

#let public-api-docs = tidy.parse-module(
  source-files.map(s => read("../src/" + s)).join("\n"),
  name: "Public API Reference",
  old-syntax: true,
  scope: (
    resume: lib,
  ),
)

#let helper-docs = tidy.parse-module(
  read("../src/helpers.typ"),
  name: "Private Helper Functions",
  old-syntax: true,
)

= Modern CV

#tidy.show-module(
  public-api-docs,
  omit-private-definitions: true,
)

= Author fields

Both the `resume` and `coverletter` functions take an `author` dictionary describing the person behind the document. `firstname`, `lastname` and `positions` are required; every other field is optional and only rendered if set. The same field list applies to both functions, and the cover letter additionally supports `credentials` and `signature`.

== Contact fields

Each contact field is rendered with its own icon, except `custom` entries, where the icon is optional. The link column shows the link built from the field value; a dash means no link.

#table(
  columns: (auto, auto, 1fr),
  table.header([*Field*], [*Link*], [*Displayed text*]),
  [`birth`], [—], [The value],
  [`phone`], [`tel:<value>`], [The value],
  [`email`], [`mailto:<value>`], [The value],
  [`github`], [`https://github.com/<value>`], [The value],
  [`gitlab`], [`https://gitlab.com/<value>`], [The value],
  [`bitbucket`], [`https://bitbucket.org/<value>`], [The value],
  [`codeberg`], [`https://codeberg.org/<value>`], [The value],
  [`linkedin`],
  [`https://www.linkedin.com/in/<value>`],
  [The author's full name],

  [`twitter`],
  [`https://twitter.com/<value>`],
  [The value, prefixed with an @ sign],

  [`telegram`], [`https://t.me/<value>`], [The value, prefixed with an @ sign],
  [`signal`],
  [The `link` field, if set],
  [The `username` field, or the value if it is a plain string],

  [`bluesky`],
  [`https://bsky.app/profile/<value>`],
  [The value, prefixed with an @ sign],

  [`mastodon`],
  [`https://mastodon.social/@<value>`],
  [The value, prefixed with an @ sign],

  [`scholar`],
  [`https://scholar.google.com/citations?user=<value>`],
  [The author's full name],

  [`orcid`], [`https://orcid.org/<value>`], [The value],
  [`website`],
  [The value, as-is],
  [The value without a leading `https://` or `http://`],

  [`custom`], [The entry's `link` field], [The entry's `text` field],
)

== Other fields

#table(
  columns: (auto, 1fr),
  table.header([*Field*], [*Description*]),
  [`firstname`],
  [Required. The author's first name, shown in the header (and in the default cover letter signature).],

  [`lastname`],
  [Required. The author's last name, shown in the header (and in the default cover letter signature).],

  [`positions`], [Required. An array of job titles, shown under the name.],
  [`address`],
  [Shown in the resume header or the cover letter heading under the positions. Prefixed with a location-crosshairs icon when `show-address-icon` is set.],

  [`credentials`],
  [Cover letter only. A string, appended to the name in the default signature.],

  [`signature`],
  [Cover letter only. Content shown above the name in the default signature (e.g., a signature image).],
)

`mastodon` always links to `mastodon.social`. For an account on another server, use a `custom` entry instead.

`signal` takes either a username string, shown without a link, or a dictionary with a `username` and an optional `link` field. A Signal username can't be turned into a link, so to make the entry clickable, set `link` to the username link you can copy in the Signal app: `signal: (username: "you.42", link: "https://signal.me/#eu/…")`.

The `custom` field is an array of dictionaries, each with the following fields:

- `text` (string, required): The displayed text.
- `icon` (string, optional): Any Font Awesome icon name, e.g. `youtube` or `forgejo`. Use it for platforms without a dedicated field, such as a self-hosted Forgejo instance or a YouTube channel.
- `link` (string, optional): The link target. Omit it to show the item without a link.

#pagebreak()

#tidy.show-module(helper-docs)
