//
//  DefaultSources.swift
//  Aidoku
//
//  MangaDex and MangaFire are installed on the first launch, so the app opens
//  with its two sources ready and the home page fills up without any setup.
//

import AidokuRunner
import Foundation

extension SourceManager {
    /// Source keys that are installed by default from the source lists.
    static let defaultSourceKeys: Set<String> = ["multi.mangadex", "multi.mangafire"]

    /// Keys of the default sources that have been installed at least once. A source the
    /// user deletes is not put back on the next launch.
    private static let installedDefaultsKey = "DefaultSources.installed"

    /// The install of this launch. The shell starts it and the feed waits for it, so
    /// the work runs once and the feed does not draw the empty page while it runs.
    private static var defaultInstallTask: Task<Void, Never>?

    /// Runs the default source install once and waits for it to finish.
    func prepareDefaultSources() async {
        if let task = Self.defaultInstallTask {
            await task.value
            return
        }
        let task = Task {
            await self.installDefaultSourcesIfNeeded()
        }
        Self.defaultInstallTask = task
        await task.value
    }

    /// Installs MangaDex and MangaFire from the loaded source lists when they are missing.
    func installDefaultSourcesIfNeeded() async {
        await waitForSourcesLoad()

        let defaults = UserDefaults.standard
        var installedDefaults = Set(defaults.stringArray(forKey: Self.installedDefaultsKey) ?? [])

        // a source that is already installed is not installed again
        let installedKeys = Set(await getSourceInfos(sorted: false, includeDisabled: true).map(\.sourceId))
        installedDefaults.formUnion(Self.defaultSourceKeys.intersection(installedKeys))

        let missingKeys = Self.defaultSourceKeys.subtracting(installedDefaults)
        if !missingKeys.isEmpty {
            await waitForSourceListsLoad()
            if await getLoadedSourceLists().isEmpty && !getSourceListURLs().isEmpty {
                // the source lists were not loading yet, start them now
                startSourceListsReload(skipUpdateNotification: true)
                await waitForSourceListsLoad()
            }
            if let (stream, count) = await installExternalSources(keys: missingKeys), count > 0 {
                for await key in stream {
                    installedDefaults.insert(key)
                }
            }
        }

        defaults.set(installedDefaults.sorted(), forKey: Self.installedDefaultsKey)
    }
}
