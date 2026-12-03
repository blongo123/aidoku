//
//  HomeView+Chrome.swift
//  Aidoku
//
//  The header at the top of the feed.
//

import SwiftUI

extension HomeView {
    var header: some View {
        HStack(spacing: 10) {
            wordmark
            Spacer(minLength: 0)
            headerButton(icon: "magnifyingglass", label: "Search") {
                NotificationCenter.default.post(name: .homeOpenSearch, object: nil)
            }
            headerButton(icon: "line.3.horizontal", label: "Menu") {
                showMenu = true
            }
        }
        .padding(.horizontal, 20)
    }

    var wordmark: some View {
        HStack(alignment: .firstTextBaseline, spacing: 1) {
            Text("MANGA")
                .font(.system(size: 25, weight: .black))
                .kerning(-0.6)
                .foregroundColor(.primary)
            Text("BEE")
                .font(.system(size: 25, weight: .black))
                .kerning(-0.6)
                .foregroundColor(accent)
        }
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
}
