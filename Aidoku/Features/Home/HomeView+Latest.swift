//
//  HomeView+Latest.swift
//  Aidoku
//
//  The new chapters list, drawn the way MangaDex lists them: a small cover,
//  the title, the chapter in the accent colour, the group and how long ago
//  the chapter came out, all on the page with no card around it.
//

import SwiftUI

extension HomeView {
    func latestSection() -> some View {
        let items = Array(viewModel.updates.prefix(8))
        return VStack(alignment: .leading, spacing: 14) {
            sectionHeader(NSLocalizedString("Latest Updates", comment: ""), showsAll: true) {
                pushScreen(HistoryView())
            }
            VStack(spacing: 14) {
                ForEach(items) { item in
                    Button {
                        open(item)
                    } label: {
                        latestRow(item)
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding(.horizontal, 16)
        }
    }

    func latestRow(_ item: HomeItem) -> some View {
        HStack(alignment: .center, spacing: 10) {
            MangaCoverView(
                source: item.source,
                coverImage: item.cover,
                width: 56,
                height: 80
            )
            .clipShape(RoundedRectangle(cornerRadius: 4, style: .continuous))
            VStack(alignment: .leading, spacing: 4) {
                Text(item.title)
                    .font(.system(size: 15, weight: .bold))
                    .foregroundColor(.primary)
                    .lineLimit(1)
                    .multilineTextAlignment(.leading)
                if let chapter = displayable(item.subtitle) {
                    HStack(spacing: 4) {
                        Image(systemName: "book.closed")
                            .font(.system(size: 11, weight: .semibold))
                        Text(chapter)
                            .font(.system(size: 13, weight: .medium))
                            .lineLimit(1)
                    }
                    .foregroundColor(accent)
                }
                HStack(spacing: 4) {
                    if let sourceName = displayable(item.sourceName) {
                        Image(systemName: "person.2")
                            .font(.system(size: 10, weight: .semibold))
                        Text(sourceName)
                            .font(.system(size: 12))
                            .lineLimit(1)
                    }
                    Spacer(minLength: 6)
                    if let time = displayable(item.time) {
                        Text(time)
                            .font(.system(size: 12))
                            .lineLimit(1)
                    }
                }
                .foregroundColor(.secondary)
            }
            Spacer(minLength: 0)
        }
        .contentShape(Rectangle())
    }
}
