//
//  HomeView+Chrome.swift
//  Aidoku
//
//  The header at the top of the feed: the menu on the left like MangaDex, the
//  wordmark next to it, and search and settings on the right like MangaFire.
//

import SwiftUI

extension HomeView {
    var header: some View {
        HStack(spacing: 10) {
            headerButton(icon: "line.3.horizontal", label: "Menu") {
                showMenu = true
            }
            wordmark
            Spacer(minLength: 8)
            headerButton(icon: "magnifyingglass", label: "Search") {
                NotificationCenter.default.post(name: .homeOpenSearch, object: nil)
            }
            headerButton(icon: "gearshape.fill", label: "Settings") {
                pushScreen(MangaBeeSettingsView())
            }
        }
        .padding(.horizontal, 16)
    }

    var wordmark: some View {
        HStack(alignment: .firstTextBaseline, spacing: 0) {
            Text("Manga")
                .font(.system(size: 23, weight: .black))
                .kerning(-0.6)
                .foregroundColor(.primary)
            Text("Bee")
                .font(.system(size: 23, weight: .black))
                .kerning(-0.6)
                .foregroundColor(accent)
        }
        .accessibilityLabel(Text("MangaBee"))
    }

    func headerButton(icon: String, label: String, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Image(systemName: icon)
                .font(.system(size: 15, weight: .semibold))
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
}
