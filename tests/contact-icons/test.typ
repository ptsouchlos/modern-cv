#import "../../src/lib.typ": *

#show: resume.with(
  author: (
    firstname: "John",
    lastname: "Smith",
    email: "js@example.com",
    website: "https://example.com",
    phone: "(+1) 111-111-1111",
    github: "ptsouchlos",
    gitlab: "ptsouchlos",
    bitbucket: "DeveloperPaul123",
    twitter: "typstapp",
    telegram: "durov",
    // `signal` also accepts a plain username string; see the
    // `contact-signal-username` test.
    signal: (
      username: "john.42",
      link: "https://signal.me/#eu/example",
    ),
    bluesky: "ptsou.bsky.social",
    mastodon: "devpaul",
    codeberg: "ptsou",
    scholar: "",
    orcid: "0000-0000-0000-000X",
    birth: "January 1, 1990",
    linkedin: "Example",
    address: "111 Example St. Example City, EX 11111",
    positions: (
      "Software Engineer",
      "Software Architect",
      "Developer",
    ),
    custom: (
      (
        text: "Youtube Channel",
        icon: "youtube",
        link: "https://example.com",
      ),
      // `icon` accepts any Font Awesome icon name, not just the ones with a
      // dedicated `author` field (e.g. self-hosted Forgejo instances).
      (
        text: "My Forgejo Instance",
        icon: "forgejo",
        link: "https://forge.example.com/js",
      ),
      // `icon` and `link` are both optional on a `custom` entry.
      (
        text: "No Icon, Has Link",
        link: "https://example.com/no-icon",
      ),
      (
        text: "No Icon, No Link",
      ),
    ),
  ),
  date: "2025-01-01",
  profile-picture: none,
)
