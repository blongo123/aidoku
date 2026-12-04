//
//  HomeView+Chrome.swift
//  Aidoku
//
//  The header at the top of the feed.
//

import SwiftUI

extension HomeView {
    var header: some View {
        HStack(spacing: 8) {
            wordmark
            Spacer(minLength: 8)
            headerButton(icon: "magnifyingglass", label: "Search") {
                NotificationCenter.default.post(name: .homeOpenSearch, object: nil)
            }
            headerButton(icon: "square.grid.2x2.fill", label: "Browse") {
                pushScreen(BrowseViewController())
            }
            headerButton(icon: "line.3.horizontal", label: "Menu") {
                showMenu = true
            }
        }
        .padding(.horizontal, 16)
    }

    var wordmark: some View {
        HStack(alignment: .firstTextBaseline, spacing: 0) {
            Text("MANGA")
                .font(.system(size: 23, weight: .black))
                .kerning(-0.7)
                .foregroundColor(.primary)
            Text("BEE")
                .font(.system(size: 23, weight: .black))
                .kerning(-0.7)
                .foregroundColor(accent)
        }
        .accessibilityLabel(Text("MangaBee"))
    }

    func headerButton(icon: String, label: String, action: @escaping () -> Void) -> some View {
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

    var searchField: some View {
        Button {
            NotificationCenter.default.post(name: .homeOpenSearch, object: nil)
        } label: {
            HStack(spacing: 10) {
                Image(systemName: "magnifyingglass")
                    .font(.system(size: 14, weight: .bold))
                    .foregroundColor(accent)
                Text(NSLocalizedString("Search manga, manhwa and manhua", comment: ""))
                    .font(.system(size: 14))
                    .foregroundColor(.secondary)
                    .lineLimit(1)
                Spacer(minLength: 0)
            }
            .padding(.horizontal, 14)
            .padding(.vertical, 12)
            .background(surface)
            .clipShape(RoundedRectangle(cornerRadius: 10, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: 10, style: .continuous)
                    .strokeBorder(Color(uiColor: .quaternarySystemFill), lineWidth: 1)
            )
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .padding(.horizontal, 16)
    }
}
