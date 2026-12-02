//
//  HomeView.swift
//  Aidoku
//
//  The landing page, styled after MangaDex and MangaFire.
//

import AidokuRunner
import SwiftUI

extension Notification.Name {
    /// Posted when the home page asks for the search tab.
    static let homeOpenSearch = Notification.Name("Aidoku.homeOpenSearch")
}

struct HomeView: View {
    @StateObject private var viewModel = ViewModel()
    @ObservedObject private var themeObserver: ThemeObserver = .shared
    @EnvironmentObject private var path: NavigationCoordinator

    private var theme: AidokuTheme { themeObserver.theme }
    private var accent: Color { Color(uiColor: theme.accent) }
    private var surface: Color { Color(uiColor: theme.surface) }
    private var canvas: Color { Color(uiColor: theme.canvas) }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 26) {
                masthead
                searchBar
                if viewModel.isLoading {
                    loadingView
                } else {
                    if !viewModel.continueReading.isEmpty {
                        continueReadingSection
                    }
                    if !viewModel.updates.isEmpty {
                        updatesSection
                    }
                    if viewModel.continueReading.isEmpty && viewModel.updates.isEmpty {
                        emptyView
                    }
                }
                sourcesSection
            }
            .padding(.top, 10)
            .padding(.bottom, 36)
            .frame(maxWidth: .infinity, alignment: .leading)
        }
        .background(canvas.ignoresSafeArea())
        .onAppear {
            Task {
                await viewModel.loadIfNeeded()
            }
        }
    }

    // MARK: Sections

    private var masthead: some View {
        VStack(alignment: .leading, spacing: 9) {
            HStack(alignment: .firstTextBaseline, spacing: 2) {
                Text("MANGA")
                    .font(.system(size: 32, weight: .black))
                    .foregroundColor(.primary)
                Text("BEE")
                    .font(.system(size: 32, weight: .black))
                    .foregroundColor(accent)
            }
            RoundedRectangle(cornerRadius: 2)
                .fill(accent)
                .frame(width: 46, height: 3)
            Text(NSLocalizedString("MangaDex and MangaFire in one app", comment: "").uppercased())
                .font(.system(size: 11, weight: .semibold))
                .kerning(1.1)
                .foregroundColor(.secondary)
        }
        .padding(.horizontal, 20)
    }

    private var searchBar: some View {
        Button {
            NotificationCenter.default.post(name: .homeOpenSearch, object: nil)
        } label: {
            HStack(spacing: 10) {
                Image(systemName: "magnifyingglass")
                    .font(.system(size: 15, weight: .semibold))
                    .foregroundColor(.secondary)
                Text(NSLocalizedString("Search manga, manhwa and manhua", comment: ""))
                    .font(.system(size: 14))
                    .foregroundColor(.secondary)
                    .lineLimit(1)
                Spacer(minLength: 0)
            }
            .padding(.horizontal, 14)
            .padding(.vertical, 12)
            .background(surface)
            .clipShape(RoundedRectangle(cornerRadius: 10))
            .overlay(
                RoundedRectangle(cornerRadius: 10)
                    .strokeBorder(Color(uiColor: .quaternarySystemFill), lineWidth: 1)
            )
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .padding(.horizontal, 20)
    }

    private var continueReadingSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            sectionHeader(NSLocalizedString("CONTINUE_READING"))
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(alignment: .top, spacing: 14) {
                    ForEach(viewModel.continueReading) { item in
                        Button {
                            open(item)
                        } label: {
                            continueReadingCard(item)
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding(.horizontal, 20)
            }
        }
    }

    private var updatesSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            sectionHeader(NSLocalizedString("Latest Updates", comment: ""))
            VStack(spacing: 8) {
                ForEach(viewModel.updates) { item in
                    Button {
                        open(item)
                    } label: {
                        updateRow(item)
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding(.horizontal, 20)
        }
    }

    private var sourcesSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            sectionHeader(NSLocalizedString("Your Sources", comment: ""))
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 10) {
                    allSourcesChip
                    ForEach(viewModel.sources) { source in
                        sourceChip(source.info)
                    }
                }
                .padding(.horizontal, 20)
            }
        }
    }

    private var loadingView: some View {
        HStack {
            Spacer(minLength: 0)
            ProgressView()
                .progressViewStyle(.circular)
            Spacer(minLength: 0)
        }
        .padding(.vertical, 40)
    }

    private var emptyView: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(NSLocalizedString("Start reading and your shelves will fill up here.", comment: ""))
                .font(.system(size: 14))
                .foregroundColor(.secondary)
                .fixedSize(horizontal: false, vertical: true)
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(surface)
        .clipShape(RoundedRectangle(cornerRadius: 10))
        .padding(.horizontal, 20)
    }

    // MARK: Pieces

    private func sectionHeader(_ title: String) -> some View {
        HStack(spacing: 8) {
            RoundedRectangle(cornerRadius: 1.5)
                .fill(accent)
                .frame(width: 3, height: 16)
            Text(title.uppercased())
                .font(.system(size: 13, weight: .bold))
                .kerning(0.9)
                .foregroundColor(.primary)
            Spacer(minLength: 0)
        }
        .padding(.horizontal, 20)
    }

    private func continueReadingCard(_ item: HomeItem) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            MangaCoverView(
                source: item.source,
                coverImage: item.cover,
                width: 104,
                height: 152
            )
            if let progress = item.progress {
                ZStack(alignment: .leading) {
                    Rectangle()
                        .fill(Color(uiColor: .quaternarySystemFill))
                        .frame(width: 104, height: 3)
                    Rectangle()
                        .fill(accent)
                        .frame(width: max(3, 104 * progress), height: 3)
                }
                .clipShape(Capsule())
                .padding(.top, 2)
            }
            Text(item.title)
                .font(.system(size: 12, weight: .semibold))
                .foregroundColor(.primary)
                .lineLimit(2)
                .multilineTextAlignment(.leading)
                .frame(width: 104, alignment: .leading)
            if let subtitle = item.subtitle {
                Text(subtitle)
                    .font(.system(size: 11))
                    .foregroundColor(.secondary)
                    .lineLimit(1)
                    .frame(width: 104, alignment: .leading)
            }
        }
    }

    private func updateRow(_ item: HomeItem) -> some View {
        HStack(spacing: 12) {
            MangaCoverView(
                source: item.source,
                coverImage: item.cover,
                width: 46,
                height: 68
            )
            VStack(alignment: .leading, spacing: 3) {
                Text(item.title)
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundColor(.primary)
                    .lineLimit(2)
                    .multilineTextAlignment(.leading)
                if let subtitle = item.subtitle {
                    Text(subtitle)
                        .font(.system(size: 12))
                        .foregroundColor(.secondary)
                        .lineLimit(1)
                }
                if let sourceName = item.sourceName, !sourceName.isEmpty {
                    Text(sourceName.uppercased())
                        .font(.system(size: 10, weight: .bold))
                        .kerning(0.6)
                        .foregroundColor(accent)
                        .lineLimit(1)
                }
            }
            Spacer(minLength: 0)
        }
        .padding(8)
        .background(surface)
        .clipShape(RoundedRectangle(cornerRadius: 10))
    }

    private var allSourcesChip: some View {
        Button {
            path.push(BrowseViewController())
        } label: {
            HStack(spacing: 8) {
                Image(systemName: "square.grid.2x2.fill")
                    .font(.system(size: 12, weight: .semibold))
                Text(NSLocalizedString("All Sources", comment: ""))
                    .font(.system(size: 12, weight: .semibold))
                    .lineLimit(1)
            }
            .foregroundColor(accent)
            .padding(.horizontal, 10)
            .padding(.vertical, 8)
            .background(accent.opacity(0.12))
            .clipShape(RoundedRectangle(cornerRadius: 9))
        }
        .buttonStyle(.plain)
    }

    private func sourceChip(_ info: SourceInfo) -> some View {
        Button {
            open(source: info)
        } label: {
            HStack(spacing: 8) {
                SourceIconView(sourceId: info.sourceId, imageUrl: info.iconUrl, iconSize: 22)
                Text(info.name)
                    .font(.system(size: 12, weight: .semibold))
                    .foregroundColor(.primary)
                    .lineLimit(1)
            }
            .padding(.horizontal, 10)
            .padding(.vertical, 8)
            .background(surface)
            .clipShape(RoundedRectangle(cornerRadius: 9))
            .overlay(
                RoundedRectangle(cornerRadius: 9)
                    .strokeBorder(Color(uiColor: .quaternarySystemFill), lineWidth: 1)
            )
        }
        .buttonStyle(.plain)
    }

    // MARK: Actions

    private func open(_ item: HomeItem) {
        let manga = AidokuRunner.Manga(
            sourceKey: item.mangaId.sourceKey,
            key: item.mangaId.mangaKey,
            title: item.title
        )
        path.push(MangaViewController(manga: manga, parent: path.rootViewController))
    }

    private func open(source info: SourceInfo) {
        guard let source = SourceManager.shared.store.source(for: info.sourceId) else { return }
        if let legacySource = source.legacySource {
            path.push(SourceViewController(source: legacySource))
        } else {
            path.push(NewSourceViewController(source: source))
        }
    }
}
