//
//  SearchSourceFilters.swift
//  Aidoku
//
//  The filters a source brings to the search tab, next to the app's own three:
//  MangaDex's status, genre and rating filters, MangaFire's type and theme
//  filters, and so on.
//

import AidokuRunner
import Foundation

enum SearchSourceFilters {
    /// Between the source key and the filter id, so two sources can both have a
    /// "Content Rating" filter without sharing one value.
    static let separator = "::"

    /// Prepares one source filter for the combined search filter list.
    static func scoped(_ filter: AidokuRunner.Filter, sourceKey: String, index: Int) -> AidokuRunner.Filter {
        var scoped = filter
        let baseId = filter.id.isEmpty ? "filter\(index)" : filter.id
        scoped.id = "\(sourceKey)\(separator)\(baseId)"
        // the search tab keeps its header chips to its own three filters
        scoped.hideFromHeader = true
        return scoped
    }

    /// The filters that belong to one source, with the source's own ids again.
    static func values(for sourceKey: String, in filters: [FilterValue]) -> [FilterValue] {
        let prefix = "\(sourceKey)\(separator)"
        return filters.compactMap { value in
            guard value.id.hasPrefix(prefix) else { return nil }
            return value.settingId(String(value.id.dropFirst(prefix.count)))
        }
    }
}

private extension FilterValue {
    /// The same filter value under another id.
    func settingId(_ newId: String) -> FilterValue {
        switch self {
            case let .text(_, value):
                return .text(id: newId, value: value)
            case let .sort(value):
                return .sort(SortFilterValue(id: newId, index: Int(value.index), ascending: value.ascending))
            case let .check(_, value):
                return .check(id: newId, value: value)
            case let .select(_, value):
                return .select(id: newId, value: value)
            case let .multiselect(_, included, excluded):
                return .multiselect(id: newId, included: included, excluded: excluded)
            case let .range(_, from, to):
                return .range(id: newId, from: from, to: to)
        }
    }
}
