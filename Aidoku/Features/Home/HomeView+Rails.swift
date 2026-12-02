//
//  HomeView+Rails.swift
//  Aidoku
//
//  The rows of manga on the home page.
//

import AidokuRunner
import SwiftUI

extension HomeView {
    // MARK: Rails

    func railSection(_ rail: FeedRail) -> some View {
        VStack(alignment: .leading, spacing: 12) {
            sectionHeader(rail.title, showsAll: rail.listing != nil) {
                open(rail: rail)
            }
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(alignment: .top, spacing: 14) {
                    ForEach(rail.items) { item in
                        Button {
                            open(item)
                        } label: {
                            railCard(item)
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding(.horizontal, 20)
            }
        }
    }

    func railCard(_ item: FeedItem) -> some View {
        VStack(alignment: .leading, spacing: 7) {
            MangaCoverView(
                source: item.source,
                coverImage: item.cover,
                width: cardWidth,
                height: cardHeight
            )
            .overlay(alignment: .bottomLeading) {
                if let rank = item.rank {
                    Text("\(rank)")
                        .font(.system(size: 30, weight: .black, design: .rounded))
                        .foregroundColor(.white)
                        .shadow(color: .black.opacity(0.65), radius: 5, x: 0, y: 2)
                        .padding(.leading, 8)
                        .padding(.bottom, 2)
                }
            }
            .overlay(alignment: .topLeading) {
                if let sourceName = item.sourceName, !sourceName.isEmpty, item.rank == nil {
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
            Text(item.title)
                .font(.system(size: 12, weight: .semibold))
                .foregroundColor(.primary)
                .lineLimit(2)
                .multilineTextAlignment(.leading)
                .frame(width: cardWidth, alignment: .leading)
            if let subtitle = item.subtitle {
                Text(subtitle)
                    .font(.system(size: 11))
                    .foregroundColor(.secondary)
                    .lineLimit(1)
                    .frame(width: cardWidth, alignment: .leading)
            }
        }
        .frame(width: cardWidth, alignment: .leading)
    }

    var continueReadingSection: some View {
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

    var newChaptersSection: some View {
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

    var sourcesSection: some View {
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

    var exploreCard: some View {
        Button {
            path.push(BrowseViewController())
        } label: {
            HStack(spacing: 12) {
                Image(systemName: "square.grid.2x2.fill")
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundColor(accent)
                    .frame(width: 36, height: 36)
                    .background(accent.opacity(0.12))
                    .clipShape(RoundedRectangle(cornerRadius: 10))
                VStack(alignment: .leading, spacing: 2) {
                    Text(NSLocalizedString("Browse all sources", comment: ""))
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundColor(.primary)
                    Text(NSLocalizedString("MangaDex, MangaFire and more", comment: ""))
                        .font(.system(size: 12))
                        .foregroundColor(.secondary)
                }
                Spacer(minLength: 8)
                Image(systemName: "chevron.right")
                    .font(.system(size: 12, weight: .bold))
                    .foregroundColor(.secondary)
            }
            .padding(12)
            .background(surface)
            .clipShape(RoundedRectangle(cornerRadius: 12))
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .strokeBorder(Color(uiColor: .quaternarySystemFill), lineWidth: 1)
            )
        }
        .buttonStyle(.plain)
        .padding(.horizontal, 20)
    }

    var emptyCard: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text(NSLocalizedString("This page fills up with manga from your sources.", comment: ""))
                .font(.system(size: 14, weight: .medium))
                .foregroundColor(.primary)
            Text(NSLocalizedString("Add MangaDex or MangaFire to see trending titles, latest updates and new releases here.", comment: ""))
                .font(.system(size: 12))
                .foregroundColor(.secondary)
                .fixedSize(horizontal: false, vertical: true)
            Button {
                path.push(BrowseViewController())
            } label: {
                Text(NSLocalizedString("Add a source", comment: ""))
                    .font(.system(size: 13, weight: .bold))
                    .foregroundColor(.white)
                    .padding(.horizontal, 14)
                    .padding(.vertical, 8)
                    .background(Capsule().fill(accent))
            }
            .buttonStyle(.plain)
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(surface)
        .clipShape(RoundedRectangle(cornerRadius: 12))
        .padding(.horizontal, 20)
    }

    var footer: some View {
        VStack(spacing: 5) {
            HStack(spacing: 1) {
                Text("MANGA")
                    .kerning(1.6)
                    .foregroundColor(.secondary)
                Text("BEE")
                    .kerning(1.6)
                    .foregroundColor(accent)
            }
            .font(.system(size: 10, weight: .heavy))
            Text(NSLocalizedString("MangaDex and MangaFire, together", comment: ""))
                .font(.system(size: 10))
                .foregroundColor(.secondary)
        }
        .frame(maxWidth: .infinity)
        .padding(.top, 6)
    }

    // MARK: Loading

    var skeleton: some View {
        VStack(alignment: .leading, spacing: 26) {
            RoundedRectangle(cornerRadius: 16, style: .continuous)
                .fill(surface)
                .frame(height: 232)
                .padding(.horizontal, 20)
            ForEach(0..<2, id: \.self) { _ in
                VStack(alignment: .leading, spacing: 12) {
                    RoundedRectangle(cornerRadius: 6)
                        .fill(surface)
                        .frame(width: 130, height: 18)
                        .padding(.horizontal, 20)
                    HStack(spacing: 14) {
                        ForEach(0..<4, id: \.self) { _ in
                            RoundedRectangle(cornerRadius: 8)
                                .fill(surface)
                                .frame(width: cardWidth, height: cardHeight)
                        }
                    }
                    .padding(.horizontal, 20)
                }
            }
        }
        .shimmering()
    }
}
