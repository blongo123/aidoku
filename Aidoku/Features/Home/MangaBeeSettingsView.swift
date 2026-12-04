//
//  MangaBeeSettingsView.swift
//  Aidoku
//
//  MangaBee's own settings page: what the feed shows and how big its covers are.
//  Everything Aidoku already offers is one row further down.
//

import SwiftUI

struct MangaBeeSettingsView: View {
    @ObservedObject var options = MangaBeeOptions.shared
    @ObservedObject var themeObserver: ThemeObserver = .shared
    @EnvironmentObject var path: NavigationCoordinator

    var theme: AidokuTheme { themeObserver.theme }
    var accent: Color { Color(uiColor: theme.accent) }

    var body: some View {
        List {
            Section {
                Toggle(isOn: $options.showTrending) {
                    row("flame.fill", NSLocalizedString("Trending now", comment: ""))
                }
                Toggle(isOn: $options.showLatest) {
                    row("clock.arrow.circlepath", NSLocalizedString("Latest updates", comment: ""))
                }
                Toggle(isOn: $options.showNewTitles) {
                    row("sparkles", NSLocalizedString("New titles", comment: ""))
                }
                Toggle(isOn: $options.showContinueReading) {
                    row("book.fill", NSLocalizedString("Continue reading", comment: ""))
                }
                Toggle(isOn: $options.showChapterList) {
                    row("list.bullet", NSLocalizedString("New chapters list", comment: ""))
                }
            } header: {
                Text(NSLocalizedString("Home feed", comment: ""))
            } footer: {
                Text(NSLocalizedString(
                    "Turn off a row to keep the feed short. The rows come from your sources, MangaDex and MangaFire first.",
                    comment: ""
                ))
            }

            Section {
                Toggle(isOn: $options.compactCovers) {
                    row("rectangle.compress.vertical", NSLocalizedString("Compact covers", comment: ""))
                }
            } header: {
                Text(NSLocalizedString("Covers", comment: ""))
            } footer: {
                Text(NSLocalizedString("Compact covers fit more titles on a row.", comment: ""))
            }

            Section {
                Button {
                    path.push(SettingsView())
                } label: {
                    HStack {
                        row("gearshape.fill", NSLocalizedString("All settings", comment: ""))
                        Spacer(minLength: 8)
                        Image(systemName: "chevron.right")
                            .font(.system(size: 12, weight: .bold))
                            .foregroundColor(.secondary)
                    }
                }
                .buttonStyle(.plain)
            } footer: {
                Text(NSLocalizedString(
                    "Reading, appearance, sources, downloads, backups and tracking live in the app's settings.",
                    comment: ""
                ))
            }
        }
        .listStyle(.insetGrouped)
        .navigationTitle(NSLocalizedString("MangaBee", comment: ""))
        .navigationBarTitleDisplayMode(.inline)
        .tint(accent)
    }

    func row(_ icon: String, _ title: String) -> some View {
        HStack(spacing: 10) {
            Image(systemName: icon)
                .font(.system(size: 13, weight: .semibold))
                .foregroundColor(accent)
                .frame(width: 20)
            Text(title)
                .foregroundColor(.primary)
        }
    }
}
