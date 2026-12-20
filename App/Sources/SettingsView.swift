import SwiftUI

struct SettingsView: View {
    @EnvironmentObject private var activityStore: GameActivityStore
    @EnvironmentObject private var downloadManager: GameDownloadManager

    @State private var showingClearHistoryAlert = false
    @State private var showingClearFavoritesAlert = false
    @State private var gameToDelete: Game?

    private let games = GameLoader.loadGames()

    private var downloadedGames: [Game] {
        games
            .filter { downloadManager.isDownloaded($0) }
            .sorted {
                $0.label.localizedCaseInsensitiveCompare($1.label)
                    == .orderedAscending
            }
    }

    var body: some View {
        List {
            Section("MyPlaza") {
                HStack {
                    Label("Favorites", systemImage: "star.fill")

                    Spacer()

                    Text("\(activityStore.favoriteIDs.count)")
                        .foregroundStyle(.secondary)
                }

                HStack {
                    Label(
                        "Recently Played",
                        systemImage: "clock.fill"
                    )

                    Spacer()

                    Text("\(activityStore.recentlyPlayedIDs.count)")
                        .foregroundStyle(.secondary)
                }

                Button(role: .destructive) {
                    showingClearHistoryAlert = true
                } label: {
                    Label(
                        "Clear Recently Played",
                        systemImage: "trash"
                    )
                }

                Button(role: .destructive) {
                    showingClearFavoritesAlert = true
                } label: {
                    Label(
                        "Clear Favorites",
                        systemImage: "star.slash"
                    )
                }
            }

            Section("Downloads") {
                if downloadedGames.isEmpty {
                    HStack {
                        Label(
                            "No Downloaded Games",
                            systemImage: "arrow.down.circle"
                        )

                        Spacer()

                        Text("0")
                            .foregroundStyle(.secondary)
                    }
                } else {
                    ForEach(downloadedGames) { game in
                        HStack {
                            Label(
                                game.label,
                                systemImage: "gamecontroller.fill"
                            )

                            Spacer()

                            Button {
                                gameToDelete = game
                            } label: {
                                Image(systemName: "trash")
                            }
                            .foregroundStyle(.red)
                            .accessibilityLabel(
                                "Delete \(game.label)"
                            )
                        }
                    }
                }
            }

            Section("GamePlaza Go") {
                HStack {
                    Text("Version")

                    Spacer()

                    Text("1")
                        .foregroundStyle(.secondary)
                }

                HStack {
                    Text("made with love by")

                    Spacer()

                    Text("techmaster2013")
                        .foregroundStyle(.secondary)
                }
            }

            Section("About") {
                HStack {
                    Label(
                        "GamePlaza",
                        systemImage: "gamecontroller.fill"
                    )

                    Spacer()

                    Text("🎮")
                }

                Text(
                    "GamePlaza Go brings the GamePlaza experience to iOS, with some offline support!"
                )
                .font(.footnote)
                .foregroundStyle(.secondary)
            }
        }
        .scrollContentBackground(.hidden)
        .navigationTitle("Settings")
        .navigationBarTitleDisplayMode(.large)
        .alert(
            "Clear Recently Played?",
            isPresented: $showingClearHistoryAlert
        ) {
            Button("Cancel", role: .cancel) {}

            Button("Clear", role: .destructive) {
                activityStore.clearRecentlyPlayed()
            }
        } message: {
            Text(
                "This will remove your recently played games."
            )
        }
        .alert(
            "Clear Favorites?",
            isPresented: $showingClearFavoritesAlert
        ) {
            Button("Cancel", role: .cancel) {}

            Button("Clear", role: .destructive) {
                activityStore.clearFavorites()
            }
        } message: {
            Text(
                "This will remove all of your favorited games."
            )
        }
        .alert(
            "Delete Download?",
            isPresented: Binding(
                get: {
                    gameToDelete != nil
                },
                set: { value in
                    if !value {
                        gameToDelete = nil
                    }
                }
            )
        ) {
            Button("Cancel", role: .cancel) {
                gameToDelete = nil
            }

            Button("Delete", role: .destructive) {
                if let game = gameToDelete {
                    try? downloadManager.delete(game: game)
                }

                gameToDelete = nil
            }
        } message: {
            if let game = gameToDelete {
                Text(
                    "This will remove the downloaded copy of \(game.label) from your iPhone."
                )
            } else {
                Text(
                    "This will remove the downloaded game from your iPhone."
                )
            }
        }
    }
}

#Preview {
    SettingsView()
        .environmentObject(GameActivityStore())
        .environmentObject(GameDownloadManager())
}
