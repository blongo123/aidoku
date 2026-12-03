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

    @State var showMenu = false
    @State private var pendingRoute: MangaBeeMenuRoute?

    var theme: AidokuTheme { themeObserver.theme }
    var accent: Color { Color(uiColor: theme.accent) }
    var surface: Color { Color(uiColor: theme.surface) }
    var canvas: Color { Color(uiColor: theme.canvas) }

    let cardWidth: CGFloat = 118
    let cardHeight: CGFloat = 168

    var body: some View {
        ScrollViewReader { proxy in
            ScrollView {
                VStack(alignment: .leading, spacing: 24) {
                    header
                    searchField
                    if !channels.isEmpty {
                        channelBar(proxy)
                    }
                    content
                }
                .padding(.top, 6)
                .padding(.bottom, 36)
                .frame(maxWidth: .infinity, alignment: .leading)
            }
            .background(canvas.ignoresSafeArea())
            .refreshable {
                await viewModel.reload()
                await feed.load()
            }
            .onAppear {
                setNavigationBarHidden(true)
                Task {
                    await viewModel.loadIfNeeded()
                    await feed.loadIfNeeded()
                }
            }
        }
        .sheet(isPresented: $showMenu, onDismiss: openPendingRoute) {
            MangaBeeMenuView(onSelect: { route in
                pendingRoute = route
                showMenu = false
            })
        }
    }

    // MARK: Menu

    private func openPendingRoute() {
        guard let route = pendingRoute else { return }
        pendingRoute = nil
        open(route)
    }

    private func open(_ route: MangaBeeMenuRoute) {
        switch route {
            case .search:
                NotificationCenter.default.post(name: .homeOpenSearch, object: nil)
            case .browse:
                pushScreen(BrowseViewController())
            case .library:
                pushScreen(LibraryViewController())
            case .history:
                pushScreen(HistoryView())
            case .downloads:
                pushScreen(DownloadsView())
            case .settings:
                pushScreen(SettingsView())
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
        }
    }
}
