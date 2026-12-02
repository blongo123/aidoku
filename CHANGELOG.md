# Changelog

Every version built from this repository is published as a GitHub release tagged
`v<version>`, with the unsigned ipa attached as `Aidoku-<version>.ipa`.
The version comes from the `VERSION` file at the root of the repository.

## 0.9.4

Every source page now opens looking like that source's website.

- Each source gets its own masthead: MangaDex draws its wordmark on the page with an
  accent rule, MangaFire, Asura, Bato and Flame draw a gradient band, and Comix,
  Manga Plus, MangaPill, WeebCentral, MangaKakalot, MangaReader and KunManga draw a
  solid band.
- Section titles follow the site: uppercase with an accent bar on MangaDex, Manga Plus,
  Bato, MangaKakalot, MangaReader and KunManga, an accent underline on MangaFire, Asura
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
