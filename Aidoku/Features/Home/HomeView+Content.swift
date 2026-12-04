//
//  HomeView+Content.swift
//  Aidoku
//
//  What the feed shows, in order.
//

import SwiftUI

extension HomeView {
    @ViewBuilder
    var content: some View {
        if feed.isLoading {
            skeleton
        } else {
            if options.showTrending, let spotlight = feed.spotlight {
                hero(spotlight)
                    .padding(.horizontal, 16)
            }
            if options.showContinueReading && !viewModel.continueReading.isEmpty {
                continueReadingSection
                    .id("section.continue")
            }
            ForEach(visibleRails) { rail in
                railSection(rail)
                    .id("section.\(rail.id)")
            }
            if options.showChapterList && !viewModel.updates.isEmpty {
                latestSection()
                    .id("section.chapters")
            }
            if feed.spotlight == nil && visibleRails.isEmpty && viewModel.updates.isEmpty {
                emptyCard
            }
            browseFooter
        }
    }
}
