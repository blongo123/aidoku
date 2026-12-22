//
//  HomeView+Hero.swift
//  Aidoku
//
//  The spotlight at the top of the feed, drawn the way MangaDex draws its
//  "Popular New Titles" banner: the cover as a dimmed backdrop, the art beside
//  the title and author, genre-style tags, and a counter with round arrows.
//

import SwiftUI

extension HomeView {
    /// The titles the spotlight steps through: the first spot of the feed, then the
    /// rest of the top row.
    var heroItems: [FeedItem] {
        var items: [FeedItem] = []
        if let spotlight = feed.spotlight {
            items.append(spotlight)
        }
        for item in feed.rails.first?.items ?? [] where !items.contains(where: { $0.id == item.id }) {
            items.append(item)
        }
        return Array(items.prefix(10))
    }

    var heroCarousel: some View {
        let items = heroItems
        let index = items.isEmpty ? 0 : min(max(heroIndex, 0), items.count - 1)
        return Group {
            if items.indices.contains(index) {
                heroBanner(items[index], index: index, count: items.count)
            }
        }
        .contentShape(Rectangle())
        .simultaneousGesture(
            DragGesture(minimumDistance: 24)
                .onEnded { value in
                    guard abs(value.translation.width) > 40, items.count > 1 else { return }
                    step(value.translation.width < 0 ? 1 : -1, count: items.count)
                }
        )
    }

    func heroBanner(_ item: FeedItem, index: Int, count: Int) -> some View {
        ZStack(alignment: .bottomLeading) {
            bannerBackdrop(item)
            VStack(alignment: .leading, spacing: 0) {
                Text(NSLocalizedString("Popular New Titles", comment: ""))
                    .font(.system(size: 22, weight: .bold))
                    .foregroundColor(.white)
                    .lineLimit(1)
                    .padding(.horizontal, 16)
                    .padding(.top, 14)
                Spacer(minLength: 12)
                HStack(alignment: .top, spacing: 14) {
                    MangaCoverView(
                        source: item.source,
                        coverImage: item.cover,
                        width: 106,
                        height: 150
                    )
                    .clipShape(RoundedRectangle(cornerRadius: 6, style: .continuous))
                    .shadow(color: .black.opacity(0.45), radius: 8, x: 0, y: 4)
                    VStack(alignment: .leading, spacing: 6) {
                        Spacer(minLength: 0)
                        Text(item.title)
                            .font(.system(size: 21, weight: .heavy))
                            .foregroundColor(.white)
                            .lineLimit(3)
                            .multilineTextAlignment(.leading)
                            .fixedSize(horizontal: false, vertical: true)
                        if let subtitle = displayable(item.subtitle) {
                            Text(subtitle)
                                .font(.system(size: 14, weight: .medium).italic())
                                .foregroundColor(.white.opacity(0.84))
                                .lineLimit(1)
                        }
                        HStack(spacing: 6) {
                            if let sourceName = displayable(item.sourceName) {
                                Text(sourceName.uppercased())
                                    .font(.system(size: 10, weight: .bold))
                                    .kerning(0.3)
                                    .foregroundColor(.white)
                                    .padding(.horizontal, 6)
                                    .padding(.vertical, 3)
                                    .background(
                                        RoundedRectangle(cornerRadius: 4, style: .continuous)
                                            .fill(accent)
                                    )
                                    .lineLimit(1)
                            }
                        }
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                }
                .padding(.horizontal, 16)
                .padding(.bottom, 10)
                Spacer(minLength: 6)
                HStack(spacing: 10) {
                    if let rank = item.rank {
                        Text("No. \(rank)")
                            .font(.system(size: 12, weight: .semibold))
                            .foregroundColor(.white.opacity(0.86))
                            .monospacedDigit()
                    }
                    Spacer(minLength: 0)
                    if count > 1 {
                        heroArrow("chevron.left") {
                            step(-1, count: count)
                        }
                        Text("\(index + 1)/\(count)")
                            .font(.system(size: 12, weight: .semibold))
                            .foregroundColor(.white.opacity(0.92))
                            .monospacedDigit()
                        heroArrow("chevron.right") {
                            step(1, count: count)
                        }
                    }
                }
                .padding(.horizontal, 16)
                .padding(.bottom, 12)
            }
        }
        .frame(height: 330)
        .clipped()
        .contentShape(Rectangle())
        .onTapGesture {
            open(item)
        }
    }

    /// The cover stretched behind the banner and dimmed, the way MangaDex tints its banner.
    @ViewBuilder
    func bannerBackdrop(_ item: FeedItem) -> some View {
        MangaCoverView(source: item.source, coverImage: item.cover)
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .clipped()
            .blur(radius: 22)
            .scaleEffect(1.25)
            .overlay(
                LinearGradient(
                    colors: [
                        Color.black.opacity(0.42),
                        Color.black.opacity(0.66),
                        Color.black.opacity(0.9)
                    ],
                    startPoint: .top,
                    endPoint: .bottom
                )
            )
    }

    func heroArrow(_ icon: String, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Image(systemName: icon)
                .font(.system(size: 13, weight: .bold))
                .foregroundColor(accent)
                .frame(width: 36, height: 36)
                .background(Circle().fill(Color.white.opacity(0.16)))
        }
        .buttonStyle(.plain)
    }

    func step(_ delta: Int, count: Int) {
        guard count > 0 else { return }
        withAnimation(.easeInOut(duration: 0.2)) {
            heroIndex = (heroIndex + delta + count) % count
        }
    }
}
