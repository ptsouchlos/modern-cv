#import "../../src/lib.typ": *

#let author = (
  firstname: "John",
  lastname: "Smith",
  positions: ("Software Engineer",),
  address: "111 Example Road",
  email: "js@example.com",
  phone: "+1 (555) 555-5555",
  website: "https://example.com",
  github: "ptsouchlos",
)

#let lang = toml("custom_lang.toml")

// Exercises a custom language file for the resume template.
#show: resume.with(
  author: author,
  profile-picture: none,
  language: "no",
  show-footer: true,
  lang_data: lang,
)

= First page
The custom footer appears on each page.

#pagebreak()

#show: coverletter.with(
  author: author,
  profile-picture: none,
  language: "no",
  show-footer: true,
  lang_data: lang,
)

#hiring-entity-info(
  entity-info: (
    target: "Company Recruitement Team",
    name: "Example, Inc.",
    street-address: "1111 EXAMPLE WAY",
    city: "EXAMPLE VIEW, EX 111111",
  ),
)

#letter-heading(
  job-position: "Software Engineer",
  addressee: "Sir or Madame",
  // See above for how to use a custom language file
  lang_data: lang,
)

= Header
Example text.
