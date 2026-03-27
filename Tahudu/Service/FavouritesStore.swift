//
//  FavouritesStore.swift
//  Tahudu
//
//  Created by Keyur Tailor on 23/03/26.
//

import Foundation

final class FavoritesStore {

    private let key = "favorite_property_ids"

    func getFavorites() -> Set<String> {
        let ids = UserDefaults.standard.array(forKey: key) as? [String] ?? []
        return Set(ids)
    }

    func saveFavorites(_ ids: Set<String>) {
        UserDefaults.standard.set(Array(ids), forKey: key)
    }
}
