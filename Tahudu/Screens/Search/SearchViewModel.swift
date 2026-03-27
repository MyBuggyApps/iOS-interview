//
//  SearchViewModel.swift
//  Tahudu
//
//  Created by Keyur Tailor on 11/03/26.
//

import Foundation

@MainActor
final class SearchViewModel: ObservableObject {
    @Published var properties: [Property] = []
    @Published var isLoading = false
    @Published var favoriteIds: Set<String> = []
    @Published var showOnlyFavorites = false
    
    var filteredProperties: [Property] {
        if showOnlyFavorites {
            return properties.filter { favoriteIds.contains($0.id) }
        } else {
            return properties
        }
    }
    
    private let service = PropertyService()
    private let favoritesStore = FavoritesStore()

    init() {
        favoriteIds = favoritesStore.getFavorites()
    }
    
    func filterButtonTapped() {
        print(#function)
    }
    
    func sortButtonTapped() {
        print(#function)
    }
    
    func favouriteButtonTapped() {
        print(#function)
        showOnlyFavorites.toggle()
    }

    func fetchProperties() async {
        isLoading = true
        do {
            properties = try await service.fetchProperties()
        } catch {
            print("Error:", error)
        }
        isLoading = false
    }
    
    func toggleFavorite(id: String) {
        if favoriteIds.contains(id) {
            favoriteIds.remove(id)
        } else {
            favoriteIds.insert(id)
        }

        favoritesStore.saveFavorites(favoriteIds)
    }
    
    func isFavorite(_ id: String) -> Bool {
        favoriteIds.contains(id)
    }
}
