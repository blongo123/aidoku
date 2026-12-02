//
//  HomeView.swift
//  Aidoku
//
//  The landing page: the MangaDex and MangaFire feed, in one place.
//

import AidokuRunner
import SwiftUI

extension Notification.Name {
    /// Posted when the home page asks for the search tab.
    static let homeOpenSearch = Notification.Name("Aidoku.homeOpenSearch")
}

struct HomeView: View {
    @StateObject var viewModel = ViewModel()
    @StateObject var feed = DiscoverFeed()
    @ObservedObject var themeObserver: ThemeObserver = .shared
    @EnvironmentObject var path: NavigationCoordinator

    var theme: AidokuTheme { themeObserver.theme }
    var accent: Color { Color(uiColor: theme.accent) }
    var surface: Color { Color(uiColor: theme.surface) }
    var canvas: Color { Color(uiColor: theme.canvas) }

    let cardWidth: CGFloat = 118
    let cardHeight: CGFloat = 168

    var body: some View {
        ScrollViewReader { proxy in
            ScrollView {
                VStack(alignment: .leading, spacing: 26) {
                    header
                    searchField
                    if !channels.isEmpty {
                        channelBar(proxy)
                    }
                    content
                    footer
                }
                .padding(.top, 4)
                .padding(.bottom, 40)
                .frame(maxWidth: .infinity, alignment: .leading)
            }
            .background(canvas.ignoresSafeArea())
            .refreshable {
                await viewModel.reload()
                await feed.load()
            }
            .onAppear {
                Task {
                    await viewModel.loadIfNeeded()
                    await feed.loadIfNeeded()
                }
            }
        }
    }

    // MARK: Chrome

    private var header: some View {
        HStack(spacing: 10) {
            HStack(alignment: .firstTextBaseline, spacing: 1) {
                Text("MANGA")
                    .font(.system(size: 24, weight: .black))
                    .kerning(-0.6)
                    .foregroundColor(.primary)
                Text("BEE")
                    .font(.system(size: 24, weight: .black))
                    .kerning(-0.6)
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
                .fill(
                    LinearGradient(
                        colors: [accent, accent.opacity(0.72)],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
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
                .overlay(
                    Circle()
                        .strokeBorder(Color(uiColor: .quaternarySystemFill), lineWidth: 1)
                )
                .accessibilityLabel(Text(label))
        }
        .buttonStyle(.plain)
    }

    private var searchField: some View {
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

    // MARK: Channels

    private struct Channel: Identifiable {
        let id: String
        let title: String
    }

    private var channels: [Channel] {
        var list: [Channel] = []
        if !viewModel.continueReading.isEmpty {
            list.append(Channel(id: "section.continue", title: NSLocalizedString("Continue", comment: "")))
        }
        for rail in feed.rails {
            list.append(Channel(id: "section.\(rail.id)", title: rail.title))
        }
        if !viewModel.sources.isEmpty {
            list.append(Channel(id: "section.sources", title: NSLocalizedString("Sources", comment: "")))
        }
        return list
    }

    private func channelBar(_ proxy: ScrollViewProxy) -> some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 8) {
                ForEach(channels) { channel in
                    Button {
                        withAnimation(.easeInOut(duration: 0.28)) {
                            proxy.scrollTo(channel.id, anchor: .top)
                        }
                    } label: {
                        Text(channel.title)
                            .font(.system(size: 12, weight: .semibold))
                            .foregroundColor(.primary)
                            .lineLimit(1)
                            .padding(.horizontal, 12)
                            .padding(.vertical, 7)
                            .background(surface)
                            .clipShape(Capsule())
                            .overlay(
                                Capsule()
                                    .strokeBorder(Color(uiColor: .quaternarySystemFill), lineWidth: 1)
                            )
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding(.horizontal, 20)
        }
    }

    // MARK: Content

    @ViewBuilder
    private var content: some View {
        if feed.isLoading {
            skeleton
        } else {
            if let spotlight = feed.spotlight {
                hero(spotlight)
                    .padding(.horizontal, 20)
            }
            if !viewModel.continueReading.isEmpty {
                continueReadingSection
                    .id("section.continue")
            }
            ForEach(feed.rails) { rail in
                railSection(rail)
                    .id("section.\(rail.id)")
            }
            if feed.spotlight == nil && feed.rails.isEmpty {
                emptyCard
            }
            if !viewModel.updates.isEmpty {
                newChaptersSection
            }
            sourcesSection
                .id("section.sources")
            exploreCard
        }
    }

    // MARK: Hero

    private func hero(_ item: FeedItem) -> some View {
        ZStack(alignment: .bottomLeading) {
            GeometryReader { geometry in
                SourceImageView(
                    source: item.source,
                    imageUrl: item.cover,
                    width: geometry.size.width,
                    height: geometry.size.height,
                    contentMode: .fill
                )
                .frame(width: geometry.size.width, height: geometry.size.height)
                .clipped()
            }
            LinearGradient(
                colors: [.black.opacity(0.05), .black.opacity(0.55), .black.opacity(0.92)],
                startPoint: .top,
                endPoint: .bottom
            )
            VStack(alignment: .leading, spacing: 9) {
                HStack(spacing: 8) {
                    Text(NSLocalizedString("TRENDING", comment: ""))
                        .font(.system(size: 9, weight: .heavy))
                        .kerning(0.8)
                        .foregroundColor(.white)
                        .padding(.horizontal, 8)
                        .padding(.vertical, 4)
                        .background(Capsule().fill(accent))
                    if let sourceName = item.sourceName, !sourceName.isEmpty {
                        Text(sourceName.uppercased())
                            .font(.system(size: 9, weight: .heavy))
                            .kerning(0.8)
                            .foregroundColor(.white.opacity(0.8))
                    }
                }
                Text(item.title)
                    .font(.system(size: 24, weight: .heavy))
                    .foregroundColor(.white)
                    .lineLimit(2)
                    .multilineTextAlignment(.leading)
                    .shadow(color: .black.opacity(0.4), radius: 6, x: 0, y: 2)
                HStack(spacing: 12) {
                    Button {
                        open(item)
                    } label: {
                        HStack(spacing: 6) {
                            Image(systemName: "play.fill")
                                .font(.system(size: 11, weight: .bold))
                            Text(NSLocalizedString("Read now", comment: ""))
                                .font(.system(size: 13, weight: .bold))
                        }
                        .foregroundColor(.white)
                        .padding(.horizontal, 16)
                        .padding(.vertical, 9)
                        .background(Capsule().fill(accent))
                    }
                    .buttonStyle(.plain)
                    if let subtitle = item.subtitle {
                        Text(subtitle)
                            .font(.system(size: 12, weight: .medium))
                            .foregroundColor(.white.opacity(0.75))
                            .lineLimit(1)
                    }
                }
            }
            .padding(16)
        }
        .frame(height: 232)
        .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 16, style: .continuous)
                .strokeBorder(Color.white.opacity(0.08), lineWidth: 1)
        )
    }
}
