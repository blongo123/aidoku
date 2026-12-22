//
//  HomeView+Pieces.swift
//  Aidoku
//
//  Section headers and cover cards used across the feed.
//

import SwiftUI

extension HomeView {
    func sectionHeader(
        _ title: String,
        showsAll: Bool = false,
        action: (() -> Void)? = nil
    ) -> some View {
        HStack(alignment: .center, spacing: 8) {
            Text(title)
                .font(.system(size: 20, weight: .semibold))
                .foregroundColor(.primary)
                .lineLimit(1)
            Spacer(minLength: 0)
            if showsAll, let action {
                Button(action: action) {
                    Image(systemName: "arrow.right")
                        .font(.system(size: 14, weight: .bold))
                        .foregroundColor(accent)
                        .frame(width: 34, height: 34)
                        .background(Circle().fill(accent.opacity(0.14)))
                }
                .buttonStyle(.plain)
                .accessibilityLabel(Text(NSLocalizedString("View all", comment: "")))
            }
        }
        .padding(.horizontal, 16)
    }

    /// The names the two sites give these rows.
    func railTitle(_ rail: FeedRail) -> String {
        switch rail.id {
            case "trending":
                return NSLocalizedString("Popular New Titles", comment: "")
            case "latest":
                return NSLocalizedString("Latest Updates", comment: "")
            case "new":
                return NSLocalizedString("Recommended for You", comment: "")
            default:
                return rail.title
        }
    }

    func readingCard(_ item: HomeItem) -> some View {
        VStack(alignment: .leading, spacing: 5) {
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
            metaRow(chapter: item.subtitle, time: item.time, width: cardWidth)
            Text(item.title)
                .font(.system(size: 13, weight: .bold))
                .foregroundColor(.primary)
                .lineLimit(2)
                .multilineTextAlignment(.leading)
                .frame(width: cardWidth, alignment: .leading)
        }
    }

    func updateCard(_ item: HomeItem) -> some View {
        VStack(alignment: .leading, spacing: 5) {
            MangaCoverView(
                source: item.source,
                coverImage: item.cover,
                width: cardWidth,
                height: cardHeight
            )
            .overlay(alignment: .topLeading) {
                if let sourceName = item.sourceName, !sourceName.isEmpty {
                    Text(sourceName.uppercased())
                        .font(.system(size: 9, weight: .bold))
                        .kerning(0.3)
                        .foregroundColor(.white)
                        .lineLimit(1)
                        .padding(.horizontal, 5)
                        .padding(.vertical, 2)
                        .background(RoundedRectangle(cornerRadius: 4, style: .continuous).fill(accent))
                        .padding(6)
                }
            }
            metaRow(chapter: item.subtitle, time: item.time, width: cardWidth)
            Text(item.title)
                .font(.system(size: 13, weight: .bold))
                .foregroundColor(.primary)
                .lineLimit(2)
                .multilineTextAlignment(.leading)
                .frame(width: cardWidth, alignment: .leading)
        }
    }
}
