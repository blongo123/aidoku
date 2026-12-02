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

    private let readingCardWidth: CGFloat = 112
    private let updateCardWidth: CGFloat = 148

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                header
                searchBar
                if viewModel.isLoading {
                    loadingView
                } else {
                    if !viewModel.continueReading.isEmpty {
                        continueReadingSection
                    }
                    if !viewModel.updates.isEmpty {
                        newChaptersSection
                        latestUpdatesSection
                    }
                    if viewModel.continueReading.isEmpty && viewModel.updates.isEmpty {
                        emptyView
                    }
                }
                sourcesSection
            }
            .padding(.top, 6)
            .padding(.bottom, 36)
            .frame(maxWidth: .infinity, alignment: .leading)
        }
        .background(canvas.ignoresSafeArea())
        .refreshable {
            await viewModel.reload()
        }
        .onAppear {
            Task {
                await viewModel.loadIfNeeded()
            }
        }
    }

    // MARK: Chrome

    private var header: some View {
        HStack(spacing: 10) {
            HStack(alignment: .firstTextBaseline, spacing: 2) {
                Text("MANGA")
                    .font(.system(size: 24, weight: .black))
                    .foregroundColor(.primary)
                Text("BEE")
                    .font(.system(size: 24, weight: .black))
                    .foregroundColor(accent)
            }
            Spacer(minLength: 0)
            headerButton(icon: "magnifyingglass", label: "Search") {
                NotificationCenter.default.post(name: .homeOpenSearch, object: nil)
            }
            headerButton(icon: "square.grid.2x2.fill", label: "Browse") {
                path.push(BrowseViewController())
            }
            Circle()
                .fill(accent)
                .frame(width: 32, height: 32)
                .overlay(
                    Text("MB")
                        .font(.system(size: 12, weight: .heavy))
                        .foregroundColor(.white)
                )
        }
        .padding(.horizontal, 20)
    }

    private func headerButton(icon: String, label: String, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Image(systemName: icon)
                .font(.system(size: 14, weight: .semibold))
                .foregroundColor(.primary)
                .frame(width: 34, height: 34)
                .background(surface)
                .clipShape(Circle())
                .accessibilityLabel(Text(label))
        }
        .buttonStyle(.plain)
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

    // MARK: Sections

    private var continueReadingSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            sectionHeader(NSLocalizedString("Continue Reading", comment: ""), showsAll: true) {
                showHistory()
            }
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(alignment: .top, spacing: 14) {
                    ForEach(viewModel.continueReading) { item in
                        Button {
                            open(item)
                        } label: {
                            readingCard(item)
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding(.horizontal, 20)
            }
        }
    }

    private var newChaptersSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            sectionHeader(NSLocalizedString("New Chapters", comment: ""), showsAll: true) {
                path.push(BrowseViewController())
            }
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(alignment: .top, spacing: 14) {
                    ForEach(viewModel.updates.prefix(12)) { item in
                        Button {
                            open(item)
                        } label: {
                            updateCard(item)
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding(.horizontal, 20)
            }
        }
    }

    private var latestUpdatesSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            sectionHeader(NSLocalizedString("Latest Updates", comment: ""), showsAll: true) {
                path.push(BrowseViewController())
            }
            VStack(spacing: 8) {
                ForEach(viewModel.updates.prefix(8)) { item in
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
            sectionHeader(NSLocalizedString("Your Sources", comment: ""), showsAll: true) {
                path.push(BrowseViewController())
            }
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

    private func sectionHeader(
        _ title: String,
        showsAll: Bool = false,
        action: (() -> Void)? = nil
    ) -> some View {
        HStack(alignment: .firstTextBaseline, spacing: 8) {
            Text(title)
                .font(.system(size: 19, weight: .bold))
                .foregroundColor(.primary)
            Spacer(minLength: 0)
            if showsAll, let action {
                Button(action: action) {
                    HStack(spacing: 4) {
                        Text(NSLocalizedString("View all", comment: ""))
                            .font(.system(size: 13, weight: .semibold))
                        Image(systemName: "chevron.right")
                            .font(.system(size: 11, weight: .bold))
                    }
                    .foregroundColor(accent)
                }
                .buttonStyle(.plain)
            }
        }
        .padding(.horizontal, 20)
    }

    private func readingCard(_ item: HomeItem) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            MangaCoverView(
                source: item.source,
                coverImage: item.cover,
                width: readingCardWidth,
                height: 158
            )
            .overlay(alignment: .bottomTrailing) {
                if let progress = item.progress {
                    percentBadge(progress)
                }
            }
            Text(item.title)
                .font(.system(size: 12, weight: .semibold))
                .foregroundColor(.primary)
                .lineLimit(2)
                .multilineTextAlignment(.leading)
                .frame(width: readingCardWidth, alignment: .leading)
            metaRow(chapter: item.subtitle, time: item.time, width: readingCardWidth)
        }
    }

    private func updateCard(_ item: HomeItem) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            MangaCoverView(
                source: item.source,
                coverImage: item.cover,
                width: updateCardWidth,
                height: 210
            )
            .overlay(alignment: .topLeading) {
                if let sourceName = item.sourceName, !sourceName.isEmpty {
                    Text(sourceName.uppercased())
                        .font(.system(size: 9, weight: .heavy))
                        .kerning(0.4)
                        .foregroundColor(.white)
                        .lineLimit(1)
                        .padding(.horizontal, 7)
                        .padding(.vertical, 4)
                        .background(Capsule().fill(Color.black.opacity(0.62)))
                        .padding(8)
                }
            }
            metaRow(chapter: item.subtitle, time: item.time, width: updateCardWidth)
            Text(item.title)
                .font(.system(size: 13, weight: .semibold))
                .foregroundColor(.primary)
                .lineLimit(2)
                .multilineTextAlignment(.leading)
                .frame(width: updateCardWidth, alignment: .leading)
        }
    }

    private func updateRow(_ item: HomeItem) -> some View {
        HStack(spacing: 12) {
            MangaCoverView(
                source: item.source,
                coverImage: item.cover,
                width: 46,
                height: 66
            )
            VStack(alignment: .leading, spacing: 4) {
                Text(item.title)
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundColor(.primary)
                    .lineLimit(2)
                    .multilineTextAlignment(.leading)
                HStack(spacing: 6) {
                    if let chapter = item.subtitle {
                        Text(chapter)
                            .font(.system(size: 12))
                            .foregroundColor(.secondary)
                            .lineLimit(1)
                    }
                    if let sourceName = item.sourceName, !sourceName.isEmpty {
                        Text(sourceName)
                            .font(.system(size: 11))
                            .foregroundColor(accent)
                            .lineLimit(1)
                    }
                }
            }
            Spacer(minLength: 8)
            if let time = item.time {
                Text(time)
                    .font(.system(size: 11))
                    .foregroundColor(.secondary)
                    .lineLimit(1)
            }
        }
        .padding(8)
        .background(surface)
        .clipShape(RoundedRectangle(cornerRadius: 10))
    }

    private func metaRow(chapter: String?, time: String?, width: CGFloat) -> some View {
        HStack(spacing: 4) {
            Image(systemName: "book.closed")
                .font(.system(size: 10, weight: .semibold))
                .foregroundColor(.secondary)
            if let chapter {
                Text(chapter)
                    .font(.system(size: 11))
                    .foregroundColor(.secondary)
                    .lineLimit(1)
            }
            Spacer(minLength: 2)
            if let time {
                Text(time)
                    .font(.system(size: 11))
                    .foregroundColor(.secondary)
                    .lineLimit(1)
            }
        }
        .frame(width: width)
    }

    private func percentBadge(_ progress: Double) -> some View {
        Text("\(Int((min(1, max(0, progress)) * 100).rounded()))%")
            .font(.system(size: 10, weight: .bold))
            .foregroundColor(.white)
            .padding(.horizontal, 7)
            .padding(.vertical, 4)
            .background(Capsule().fill(Color.black.opacity(0.7)))
            .padding(8)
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

    /// Switches the tab bar to the history tab.
    private func showHistory() {
        if let tabBarController = path.rootViewController?.tabBarController {
            tabBarController.selectedIndex = 2
        } else {
            path.push(BrowseViewController())
        }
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
