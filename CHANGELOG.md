# Changelog

Every version built from this repository is published as a GitHub release tagged
`v<version>`, with the unsigned ipa attached as `Aidoku-<version>.ipa`.
The version comes from the `VERSION` file at the root of the repository.

## 0.9.9

The tab bar is really gone this time, and the feed has a MangaDex and MangaFire shape.

- The tab bar is taken out of the view hierarchy instead of only being hidden, so no iOS
  version can draw it over the feed. The row of Home, Library, History, Settings and Search
  buttons at the bottom of the screen is gone for good.
- The header is the MangaFire bar: the wordmark on the left and round search, browse and
  menu buttons on the right, with the MangaDex style search field underneath it.
- Latest updates are drawn as a list of rows, the way MangaDex lists them: cover, title,
  chapter badge, source and how long ago the chapter came out.
- The page ends with a browse card that opens the source list.
- There is a new MangaBee settings page behind the menu's Settings row: switch the trending,
  latest, new titles, continue reading and chapter list rows on or off, pick compact covers,
  and jump to the rest of the app's settings from there.

## 0.9.8

The tab bar is gone: MangaBee opens straight into the feed.

- The row of Home, Library, History, Settings and Search tabs at the bottom of the app
  is gone, and the feed now fills the screen from the top edge to the bottom one, the way
  MangaFire does. The empty navigation bar that used to sit above the wordmark is gone too.
- A menu button next to the search button opens the MangaBee panel: Library, History,
  Downloads, Search, Browse sources and Settings all live there, so the feed is the only
  chrome you see.
- Search keeps a home button in its navigation bar, so opening search from a series page
  no longer leaves you without a way back to the feed.
- The feed dropped the Your Sources rail, the Browse all sources card and the footer,
  leaving only artwork, titles, chapters and progress badges on the page.
- Placeholder metadata such as "Unknown" is no longer drawn under covers.

## 0.9.7

The home page now opens on a full feed instead of an empty shell.

- A spotlight card at the top of the page features the number one trending title with its
  cover, source and a Read now button.
- Trending now, Latest updates and New titles are pulled live from the installed sources
  (MangaDex and MangaFire first), so the page has covers on it the first time the app opens,
  before you have read or followed anything.
- View all on a rail opens that source's own listing page, and the channel chips under the
  search bar jump to a section.
- Skeleton placeholders shimmer while the feed loads, and pull to refresh rebuilds it.
- Covers in the trending rail carry their rank, and every rail shows the source the title
  came from.

## 0.9.6

The adult sources are gone, and the home page sits closer to the two sites.

- nhentai, e-hentai, hitomi and comix are removed from the app: they are deleted from
  the device when the app starts, and they no longer appear in any source list, so they
  cannot be added back from the app.
- Home page chrome now reads like MangaFire and MangaDex: round search and browse buttons
  next to the MangaBee wordmark, section titles with a View all link, a New Chapters rail
  with the source name on each cover, reading percentage badges on Continue Reading
  covers, chapter and time metadata under every title, and pull to refresh.
- Continue Reading's View all opens the History tab, and Latest Updates, New Chapters and
  Your Sources open Browse.

## 0.9.5

The app now opens on a home page that mixes MangaDex and MangaFire.

- New Home tab, and it is the first thing you see when the app launches: a MangaBee
  wordmark with an accent rule, a search bar that jumps straight to search, Continue
  Reading covers with a reading-progress line, a Latest Updates list showing the chapter
  and how long ago it arrived, and a rail of your sources with All Sources at the front.
- Source updates are reachable from the home page, and tapping a source chip opens that
  source's page just like tapping it in Browse did.
- New MangaBee appearance theme, selected by default: MangaDex's clean light canvas and
  orange `#FF6740` accent, with MangaFire's deep `#0E0E12` dark canvas.
- Themes, accent color, corner radius, cover borders, light/dark mode and layout are still
  under Settings, and the old MangaDex, MangaFire, Graphite, Sepia and System themes are
  still there to pick from.

## 0.9.4

Every source page now opens looking like that source's website.

- Each source gets its own masthead: MangaDex draws its wordmark on the page with an
  accent rule, MangaFire, Asura, Bato and Flame draw a gradient band, and Comix,
  Manga Plus, MangaPill, WeebCentral, MangaKakalot, MangaReader and KunManga draw a
  solid band.
- Section titles follow the site: uppercase with an accent bar on MangaDex,
  Manga Plus, Bato, MangaKakalot, MangaReader and KunManga, an accent underline on MangaFire, Asura
  and WeebCentral, and an accent capsule on Comix, MangaPill and Flame.
- The Home / Popular / Recently Added chips take the site's own button shape: square on
  MangaDex and Manga Plus, softly rounded on MangaFire and Bato, pills on Comix and
  MangaPill.
- Wordmarks and taglines name the site you are in, so its page reads like its
  counterpart.

## 0.9.3

Sources look and feel like their own websites.

- New `SourceStyle` registry with a palette, cover shape and grid density for MangaDex,
  MangaFire, Comix, Manga Plus, Asura Scans, MangaPill, Bato, WeebCentral,
  MangaKakalot/NatoManga, MangaReader, Flame Comics and KunManga/Toonily.
- Opening a source switches the app to that site's accent, canvas, surface and cover
  treatment, and adjusts how many covers fit per row: MangaDex and Comix show three,
  MangaFire and Asura show two large posters.
- Manga pages keep the source's look; leaving the source restores your own appearance
  settings.
- Buttons, links and cover shadows inside source pages follow the site's accent.

## 0.9.2

First personalised build.

- Theme presets: MangaDex, MangaFire, Graphite, Sepia and System, each with its own
  canvas, surface and accent colours.
- Accent colour picker with nine hand-picked colours, or "match the theme".
- Corner radius and cover border controls that apply to library and browse covers.
- Settings regrouped into Reading, Content and System instead of one long list.
- App accent changed from pink to the MangaDex orange `#FF6740`.
- Unsigned ipa build published automatically on every push to `main`.
