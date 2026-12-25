#import "../../src/lib.typ": *

// `signal` given as a plain string is shown as the username without a link,
// since a Signal username can't be turned into a link on its own.
#show: resume.with(
  author: (
    firstname: "John",
    lastname: "Smith",
    email: "js@example.com",
    signal: "john.42",
    positions: ("Software Engineer",),
  ),
  date: "2025-01-01",
  profile-picture: none,
)
