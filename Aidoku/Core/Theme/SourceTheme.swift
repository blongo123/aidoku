//
//  SourceTheme.swift
//  Aidoku
//
//  Restyles the app so that browsing a source feels like browsing its website.
//

import SwiftUI
import UIKit

/// How a source lays its covers out on its own website.
enum SourceCardStyle: Equatable {
    /// Flat covers with no outline, the way MangaFire lays them out.
    case plain
    /// Covers with a hairline outline, the way MangaDex lays them out.
    case outlined
    /// Covers floating on a soft shadow, the way Comix lays them out.
    case elevated
}

/// The look of one source's website.
struct SourceStyle: Equatable {
    /// Canonical id of the site.
    let key: String
    /// Name shown to the user.
    let name: String
    /// Lowercase fragments matched against a source key (e.g. "en.mangadex").
    let tokens: [String]

    var accentLight: UInt32 = 0xFF6740
    var accentDark: UInt32 = 0xFF6740
    var canvasLight: UInt32 = 0xFFFFFF
    var canvasDark: UInt32 = 0x111114
    var surfaceLight: UInt32 = 0xF4F4F6
    var surfaceDark: UInt32 = 0x1B1C21
    var coverRadius: CGFloat = 8
    var cards: SourceCardStyle = .outlined
    /// Covers per row, or `nil` to follow the user's layout setting.
    var columns: Int?
    /// True when the website is dark, so its accent is tuned for a dark canvas.
    var darkSite: Bool = false
}

/// Known source websites.
enum SourceCatalog {
    static let styles: [SourceStyle] = [
        SourceStyle(
            key: "mangadex",
            name: "MangaDex",
            tokens: ["mangadex"],
            accentLight: 0xFF6740,
            accentDark: 0xFF6740,
            canvasLight: 0xF6F6F8,
            canvasDark: 0x191A1E,
            surfaceLight: 0xFFFFFF,
            surfaceDark: 0x23242B,
            coverRadius: 4,
            cards: .outlined,
            columns: 3
        ),
        SourceStyle(
            key: "mangafire",
            name: "MangaFire",
            tokens: ["mangafire"],
            accentLight: 0xF5A623,
            accentDark: 0xF5A623,
            canvasLight: 0xFFFFFF,
            canvasDark: 0x0E0E12,
            surfaceLight: 0xF4F4F6,
            surfaceDark: 0x17181E,
            coverRadius: 8,
            cards: .plain,
            columns: 2,
            darkSite: true
        ),
        SourceStyle(
            key: "comick",
            name: "Comix",
            tokens: ["comick", "comix"],
            accentLight: 0x4E7CFF,
            accentDark: 0x6D93FF,
            canvasLight: 0xF7F8FB,
            canvasDark: 0x15171C,
            surfaceLight: 0xFFFFFF,
            surfaceDark: 0x1E2027,
            coverRadius: 10,
            cards: .elevated,
            columns: 3
        ),
        SourceStyle(
            key: "mangaplus",
            name: "Manga Plus",
            tokens: ["mangaplus", "manga-plus"],
            accentLight: 0xE7322F,
            accentDark: 0xFF5B54,
            canvasLight: 0xFFFFFF,
            canvasDark: 0x141414,
            surfaceLight: 0xF5F5F5,
            surfaceDark: 0x1F1F1F,
            coverRadius: 6,
            cards: .outlined,
            columns: 3
        ),
        SourceStyle(
            key: "asura",
            name: "Asura Scans",
            tokens: ["asura"],
            accentLight: 0xFF7A00,
            accentDark: 0xFF8A2B,
            canvasLight: 0xFFFFFF,
            canvasDark: 0x0F1115,
            surfaceLight: 0xF5F6F8,
            surfaceDark: 0x191C22,
            coverRadius: 6,
            cards: .elevated,
            columns: 2,
            darkSite: true
        ),
        SourceStyle(
            key: "mangapill",
            name: "MangaPill",
            tokens: ["mangapill"],
            accentLight: 0x8B5CF6,
            accentDark: 0xA78BFA,
            canvasLight: 0xFAFAFC,
            canvasDark: 0x16151C,
            surfaceLight: 0xFFFFFF,
            surfaceDark: 0x201F2A,
            coverRadius: 6,
            cards: .outlined,
            columns: 3
        ),
        SourceStyle(
            key: "bato",
            name: "Bato",
            tokens: ["bato"],
            accentLight: 0xF0546B,
            accentDark: 0xFF7188,
            canvasLight: 0xFFFFFF,
            canvasDark: 0x141216,
            surfaceLight: 0xF6F5F7,
            surfaceDark: 0x1E1B21,
            coverRadius: 6,
            cards: .outlined,
            columns: 3
        ),
        SourceStyle(
            key: "weebcentral",
            name: "WeebCentral",
            tokens: ["weebcentral"],
            accentLight: 0xFF5A1F,
            accentDark: 0xFF7038,
            canvasLight: 0xFFFFFF,
            canvasDark: 0x101014,
            surfaceLight: 0xF4F4F6,
            surfaceDark: 0x191A1F,
            coverRadius: 8,
            cards: .plain,
            columns: 2,
            darkSite: true
        ),
        SourceStyle(
            key: "mangakakalot",
            name: "MangaKakalot",
            tokens: ["mangakakalot", "natomanga", "manganato"],
            accentLight: 0xFF9900,
            accentDark: 0xFFB03A,
            canvasLight: 0xFFFFFF,
            canvasDark: 0x131316,
            surfaceLight: 0xF6F6F6,
            surfaceDark: 0x1C1C20,
            coverRadius: 6,
            cards: .outlined,
            columns: 3
        ),
        SourceStyle(
            key: "mangareader",
            name: "MangaReader",
            tokens: ["mangareader", "mangapanda"],
            accentLight: 0x3B82F6,
            accentDark: 0x609BFF,
            canvasLight: 0xFFFFFF,
            canvasDark: 0x12151B,
            surfaceLight: 0xF5F7FA,
            surfaceDark: 0x1B1F27,
            coverRadius: 6,
            cards: .outlined,
            columns: 3
        ),
        SourceStyle(
            key: "flamecomics",
            name: "Flame Comics",
            tokens: ["flamecomics"],
            accentLight: 0xFF4757,
            accentDark: 0xFF6B78,
            canvasLight: 0xFFFFFF,
            canvasDark: 0x121013,
            surfaceLight: 0xF5F5F6,
            surfaceDark: 0x1D1A1E,
            coverRadius: 8,
            cards: .elevated,
            columns: 2,
            darkSite: true
        ),
        SourceStyle(
            key: "kunmanga",
            name: "KunManga",
            tokens: ["kunmanga", "toonily", "madara"],
            accentLight: 0xFF6B00,
            accentDark: 0xFF8534,
            canvasLight: 0xFFFFFF,
            canvasDark: 0x121114,
            surfaceLight: 0xF5F4F6,
            surfaceDark: 0x1C1A1F,
            coverRadius: 8,
            cards: .plain,
            columns: 3
        )
    ]

    /// The style of the source with the given key, or `nil` when the site isn't known.
    static func style(for sourceKey: String) -> SourceStyle? {
        let key = sourceKey.lowercased()
        return styles.first { style in
            style.tokens.contains { key.contains($0) }
        }
    }

    /// The display name of the source's website.
    static func name(for sourceKey: String) -> String? {
        style(for: sourceKey)?.name
    }
}

/// Keeps the app styled like the website of the source being browsed.
///
/// Views call `activate(sourceKey:)` when they show a source and `deactivate(sourceKey:)`
/// when they leave it; the theme manager then repaints the whole app.
final class SourceThemeManager {
    static let shared = SourceThemeManager()

    private(set) var activeKey: String?
    private(set) var activeStyle: SourceStyle?

    private init() {}

    /// True while a known source is being browsed.
    var isActive: Bool { activeStyle != nil }

    /// Switches to the style of the given source (does nothing for unknown sites).
    func activate(sourceKey: String?) {
        guard let sourceKey, let style = SourceCatalog.style(for: sourceKey) else {
            deactivate()
            return
        }
        guard style.key != activeStyle?.key else {
            activeKey = sourceKey
            return
        }
        activeKey = sourceKey
        activeStyle = style
        ThemeManager.shared.reload()
    }

    /// Restores the user's own appearance. When a key is passed, only that source's style is cleared.
    func deactivate(sourceKey: String? = nil) {
        guard let activeStyle else { return }
        if let sourceKey, SourceCatalog.style(for: sourceKey)?.key != activeStyle.key {
            return
        }
        activeKey = nil
        self.activeStyle = nil
        ThemeManager.shared.reload()
    }
}

/// Republishes theme changes so SwiftUI views can react to them.
final class ThemeObserver: ObservableObject {
    static let shared = ThemeObserver()

    @Published private(set) var theme = ThemeManager.shared.theme

    private init() {
        NotificationCenter.default.addObserver(
            forName: .aidokuThemeDidChange,
            object: nil,
            queue: .main
        ) { [weak self] _ in
            self?.theme = ThemeManager.shared.theme
        }
    }
}
