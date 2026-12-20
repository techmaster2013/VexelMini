//
//  GameActivityStore.swift
//  GamePlaza Go
//
//  Created by Hamoody on 9/21/26.
//


import Foundation
import Combine

@MainActor
final class GameActivityStore: ObservableObject {

    @Published private(set) var favoriteIDs: Set<String>
    @Published private(set) var recentlyPlayedIDs: [String]

    private let favoritesKey = "GamePlazaGo.Favorites"
    private let recentlyPlayedKey = "GamePlazaGo.RecentlyPlayed"

    init() {
        let savedFavorites =
            UserDefaults.standard.stringArray(
                forKey: favoritesKey
            ) ?? []

        let savedRecentlyPlayed =
            UserDefaults.standard.stringArray(
                forKey: recentlyPlayedKey
            ) ?? []

        favoriteIDs = Set(savedFavorites)
        recentlyPlayedIDs = savedRecentlyPlayed
    }

    func isFavorite(_ game: Game) -> Bool {
        favoriteIDs.contains(game.id)
    }

    func toggleFavorite(_ game: Game) {
        if favoriteIDs.contains(game.id) {
            favoriteIDs.remove(game.id)
        } else {
            favoriteIDs.insert(game.id)
        }

        saveFavorites()
    }

    func markPlayed(_ game: Game) {
        recentlyPlayedIDs.removeAll {
            $0 == game.id
        }

        recentlyPlayedIDs.insert(
            game.id,
            at: 0
        )

        // Keep the list reasonably small.
        if recentlyPlayedIDs.count > 20 {
            recentlyPlayedIDs.removeLast(
                recentlyPlayedIDs.count - 20
            )
        }

        saveRecentlyPlayed()
    }

    func clearRecentlyPlayed() {
        recentlyPlayedIDs.removeAll()
        saveRecentlyPlayed()
    }

    func clearFavorites() {
        favoriteIDs.removeAll()
        saveFavorites()
    }

    private func saveFavorites() {
        UserDefaults.standard.set(
            Array(favoriteIDs),
            forKey: favoritesKey
        )
    }

    private func saveRecentlyPlayed() {
        UserDefaults.standard.set(
            recentlyPlayedIDs,
            forKey: recentlyPlayedKey
        )
    }
}