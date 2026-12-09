#import "../../src/lib.typ": *

// `contact-items-inset` must reach the contact items in the header, not only
// the address line. The inset is deliberately large so that ignoring it is
// obvious in the reference image.
#show: coverletter.with(
  author: (
    firstname: "John",
    lastname: "Smith",
    email: "js@example.com",
    phone: "(+1) 111-111-1111",
    github: "ptsouchlos",
    address: "111 Example St. Example City, EX 11111",
    positions: ("Software Engineer",),
  ),
  profile-picture: none,
  contact-items-inset: (left: 20pt),
  show-address-icon: true,
  date: "2025-01-01",
)

= About Me
#lorem(20)
