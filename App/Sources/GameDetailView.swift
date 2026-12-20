import SwiftUI

struct GameDetailView: View {
    let game: Game

    @EnvironmentObject private var downloadManager: GameDownloadManager
    @EnvironmentObject private var activityStore: GameActivityStore

    @State private var ageGatePassed = false

    private var requiresAgeGate: Bool {
        game.label == "My Femboy Roommate"
    }

    var body: some View {
        Group {
            if requiresAgeGate && !ageGatePassed {
                AgeGateView(
                    game: game,
                    onContinue: {
                        ageGatePassed = true
                    }
                )
                .ignoresSafeArea()
            } else if let localURL = downloadManager.localURL(for: game) {
                GameWebView(
                    url: localURL,
                    isLocal: true
                )
                .ignoresSafeArea()
            } else if let url = URL(string: game.url) {
                GameWebView(
                    url: url,
                    isLocal: false
                )
                .ignoresSafeArea()
            } else {
                Text("Invalid game URL")
            }
        }
        .navigationTitle(game.label)
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItemGroup(placement: .topBarTrailing) {
                Button {
                    activityStore.toggleFavorite(game)
                } label: {
                    Image(
                        systemName: activityStore.isFavorite(game)
                            ? "star.fill"
                            : "star"
                    )
                }
                .tint(
                    Color(
                        red: 0.957,
                        green: 0.561,
                        blue: 0.694
                    )
                )

                if game.downloadURL != nil {
                    downloadButton
                }
            }
        }
        .onAppear {
            activityStore.markPlayed(game)
        }
    }

    @ViewBuilder
    private var downloadButton: some View {
        if downloadManager.isDownloading(game) {
            ProgressView()
        } else if downloadManager.isDownloaded(game) {
            Image(systemName: "checkmark.circle.fill")
                .foregroundStyle(.green)
        } else {
            Button {
                Task {
                    do {
                        try await downloadManager.download(game: game)
                    } catch {
                        print("❌ Download failed:", error)
                    }
                }
            } label: {
                Image(systemName: "arrow.down.circle")
            }
            .accessibilityLabel("Download \(game.label)")
        }
    }
}
