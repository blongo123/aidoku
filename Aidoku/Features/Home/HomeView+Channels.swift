//
//  HomeView+Channels.swift
//  Aidoku
//
//  The chips that jump to a section of the feed.
//

import SwiftUI

extension HomeView {
    struct Channel: Identifiable {
        let id: String
        let title: String
    }

    var channels: [Channel] {
        var list: [Channel] = []
        if options.showContinueReading && !viewModel.continueReading.isEmpty {
            list.append(Channel(id: "section.continue", title: NSLocalizedString("Continue", comment: "")))
        }
        for rail in visibleRails {
            list.append(Channel(id: "section.\(rail.id)", title: rail.title))
        }
        if options.showChapterList && !viewModel.updates.isEmpty {
            list.append(Channel(id: "section.chapters", title: NSLocalizedString("Chapters", comment: "")))
        }
        return list
    }

    func channelBar(_ proxy: ScrollViewProxy) -> some View {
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
            .padding(.horizontal, 16)
        }
    }
}
