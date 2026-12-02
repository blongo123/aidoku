//
//  HomeView+Pieces.swift
//  Aidoku
//
//  Cards, chips and actions used across the home page.
//

import AidokuRunner
import SwiftUI

extension HomeView {
    // MARK: Pieces

    func sectionHeader(
        _ title: String,
        showsAll: Bool = false,
        action: (() -> Void)? = nil
    ) -> some View {
        HStack(alignment: .firstTextBaseline, spacing: 8) {
            Rectangle()
                .fill(accent)
                .frame(width: 3, height: 16)
                .clipShape(Capsule())
                .offset(y: 2)
            Text(title)
                .font(.system(size: 18, weight: .bold))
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

    func readingCard(_ item: HomeItem) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            MangaCoverView(
                source: item.source,
                coverImage: item.cover,
                width: cardWidth,
                height: cardHeight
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
                .frame(width: cardWidth, alignment: .leading)
            metaRow(chapter: item.subtitle, time: item.time, width: cardWidth)
        }
    }

    func updateCard(_ item: HomeItem) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            MangaCoverView(
                source: item.source,
                coverImage: item.cover,
                width: cardWidth,
                height: cardHeight
            )
            .overlay(alignment: .topLeading) {
                if let sourceName = item.sourceName, !sourceName.isEmpty {
                    Text(sourceName.uppercased())
                        .font(.system(size: 8, weight: .heavy))
                        .kerning(0.3)
                        .foregroundColor(.white)
                        .lineLimit(1)
                        .padding(.horizontal, 6)
                        .padding(.vertical, 3)
                        .background(Capsule().fill(Color.black.opacity(0.62)))
                        .padding(6)
                }
            }
            metaRow(chapter: item.subtitle, time: item.time, width: cardWidth)
            Text(item.title)
                .font(.system(size: 12, weight: .semibold))
                .foregroundColor(.primary)
                .lineLimit(2)
                .multilineTextAlignment(.leading)
                .frame(width: cardWidth, alignment: .leading)
        }
    }

    func metaRow(chapter: String?, time: String?, width: CGFloat) -> some View {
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

    func percentBadge(_ progress: Double) -> some View {
        Text("\(Int((min(1, max(0, progress)) * 100).rounded()))%")
            .font(.system(size: 10, weight: .bold))
            .foregroundColor(.white)
            .padding(.horizontal, 7)
            .padding(.vertical, 4)
            .background(Capsule().fill(Color.black.opacity(0.7)))
            .padding(8)
    }

    var allSourcesChip: some View {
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

    func sourceChip(_ info: SourceInfo) -> some View {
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

    func open(_ item: HomeItem) {
        let manga = AidokuRunner.Manga(
            sourceKey: item.mangaId.sourceKey,
            key: item.mangaId.mangaKey,
            title: item.title
        )
        path.push(MangaViewController(manga: manga, parent: path.rootViewController))
    }

    func open(_ item: FeedItem) {
        let manga = AidokuRunner.Manga(
            sourceKey: item.mangaId.sourceKey,
            key: item.mangaId.mangaKey,
            title: item.title
        )
        path.push(MangaViewController(manga: manga, parent: path.rootViewController))
    }

    func open(rail: FeedRail) {
        guard let source = rail.source, let listing = rail.listing else { return }
        path.push(SourceListingViewController(source: source, listing: listing))
    }

    /// Switches the tab bar to the history tab.
    func showHistory() {
        if let tabBarController = path.rootViewController?.tabBarController {
            tabBarController.selectedIndex = 2
        } else {
            path.push(BrowseViewController())
        }
    }

    func open(source info: SourceInfo) {
        guard let source = SourceManager.shared.store.source(for: info.sourceId) else { return }
        if let legacySource = source.legacySource {
            path.push(SourceViewController(source: legacySource))
        } else {
            path.push(NewSourceViewController(source: source))
        }
    }
}
