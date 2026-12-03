//
//  HomeView+Hero.swift
//  Aidoku
//
//  The spotlight card at the top of the feed.
//

import SwiftUI

extension HomeView {
    func hero(_ item: FeedItem) -> some View {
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
                    if let subtitle = displayable(item.subtitle) {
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
