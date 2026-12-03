//
//  MangaBeeShell.swift
//  Aidoku
//
//  MangaBee has no tab bar: the feed fills the screen and everything else is
//  reached from the menu on the home page.
//

import UIKit

final class MangaBeeShellController: TabBarController {
    override func viewDidLoad() {
        super.viewDidLoad()
        hideTabBar()
        hideHomeNavigationBar()
        addSearchHomeButton()
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        hideTabBar()
    }

    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        hideTabBar()
    }

    /// Keeps the bar hidden, even on the screens that still ask for it back.
    private func hideTabBar() {
        if #available(iOS 26.0, *) {
            if !isTabBarHidden {
                isTabBarHidden = true
            }
        } else if !tabBar.isHidden {
            tabBar.isHidden = true
        }
    }

    private var homeNavigationController: UINavigationController? {
        viewControllers?.first as? UINavigationController
    }

    private var searchNavigationController: UINavigationController? {
        viewControllers?
            .compactMap { $0 as? UINavigationController }
            .first { $0.viewControllers.first is SearchViewController }
    }

    /// The feed draws its own header, so it starts at the top edge.
    private func hideHomeNavigationBar() {
        homeNavigationController?.setNavigationBarHidden(true, animated: false)
    }

    /// Search lives in its own tab, so it needs a way back to the feed.
    private func addSearchHomeButton() {
        guard
            let searchNavigationController,
            let searchRoot = searchNavigationController.viewControllers.first,
            searchRoot.navigationItem.leftBarButtonItem == nil
        else { return }
        searchRoot.navigationItem.leftBarButtonItem = UIBarButtonItem(
            image: UIImage(systemName: "house"),
            style: .plain,
            target: self,
            action: #selector(returnToFeed)
        )
    }

    @objc private func returnToFeed() {
        if #available(iOS 26.0, *), let first = tabs.first {
            selectedTab = first
        } else {
            selectedIndex = 0
        }
    }
}
