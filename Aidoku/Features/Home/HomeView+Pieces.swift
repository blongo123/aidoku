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
}
