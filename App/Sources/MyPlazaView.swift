import SwiftUI

struct MyPlazaView: View {
    private let games: [Game] = GameLoader.loadGames()

    @EnvironmentObject private var activityStore: GameActivityStore

    private var favoriteGames: [Game] {
        games.filter {
            activityStore.favoriteIDs.contains($0.id)
        }
        .sorted {
            $0.label.localizedCaseInsensitiveCompare($1.label)
                == .orderedAscending
        }
    }

    private var recentlyPlayedGames: [Game] {
        activityStore.recentlyPlayedIDs.compactMap { id in
            games.first {
                $0.id == id
            }
        }
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 28) {

                // MARK: Header

                VStack(alignment: .leading, spacing: 8) {
                    Text("Your favorites and recently played games.")
                        .font(.system(size: 16))
                        .foregroundStyle(
                            .white.opacity(0.7)
                        )
                }

                // MARK: Favorites

                VStack(alignment: .leading, spacing: 14) {
                    Text("FAVORITES")
                        .font(
                            .system(
                                size: 13,
                                weight: .bold
                            )
                        )
                        .tracking(1.5)
                        .foregroundStyle(
                            Color(
                                red: 0.957,
                                green: 0.561,
                                blue: 0.694
                            )
                        )

                    if favoriteGames.isEmpty {
                        EmptyPlazaCard(
                            icon: "star",
                            title: "No Favorites Yet",
                            message: "Tap the star on a game to save it here."
                        )
                    } else {
                        ForEach(favoriteGames) { game in
                            GameRow(game: game)
                        }
                    }
                }

                // MARK: Recently Played

                VStack(alignment: .leading, spacing: 14) {
                    Text("RECENTLY PLAYED")
                        .font(
                            .system(
                                size: 13,
                                weight: .bold
                            )
                        )
                        .tracking(1.5)
                        .foregroundStyle(
                            Color(
                                red: 0.957,
                                green: 0.561,
                                blue: 0.694
                            )
                        )

                    if recentlyPlayedGames.isEmpty {
                        EmptyPlazaCard(
                            icon: "clock",
                            title: "Nothing Played Yet",
                            message: "Games you play will appear here."
                        )
                    } else {
                        ForEach(recentlyPlayedGames) { game in
                            GameRow(game: game)
                        }
                    }
                }
            }
            .padding(.horizontal, 20)
            .padding(.top, 20)
            .padding(.bottom, 30)
        }
        .scrollContentBackground(.hidden)
        .background(.clear)
        .navigationTitle("MyPlaza")
        .navigationBarTitleDisplayMode(.large)
    }
}

// MARK: - Game Row

struct GameRow: View {
    let game: Game

    var body: some View {
        NavigationLink {
            GameDetailView(game: game)
        } label: {
            HStack(spacing: 14) {
                Image(systemName: "gamecontroller.fill")
                    .font(.system(size: 18))
                    .foregroundStyle(
                        Color(
                            red: 0.957,
                            green: 0.561,
                            blue: 0.694
                        )
                    )

                Text(game.label)
                    .font(
                        .system(
                            size: 17,
                            weight: .medium
                        )
                    )
                    .foregroundStyle(.white)

                Spacer()

                Image(systemName: "chevron.right")
                    .font(
                        .system(
                            size: 12,
                            weight: .bold
                        )
                    )
                    .foregroundStyle(
                        .white.opacity(0.4)
                    )
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 17)
            .frame(maxWidth: .infinity)
            .background(
                RoundedRectangle(cornerRadius: 14)
                    .fill(
                        Color(
                            red: 0.098,
                            green: 0.059,
                            blue: 0.149
                        )
                        .opacity(0.9)
                    )
            )
            .overlay(
                RoundedRectangle(cornerRadius: 14)
                    .stroke(
                        Color(
                            red: 0.482,
                            green: 0.122,
                            blue: 0.635
                        )
                        .opacity(0.7),
                        lineWidth: 1
                    )
            )
        }
        .buttonStyle(.plain)
    }
}

// MARK: - Empty State

struct EmptyPlazaCard: View {
    let icon: String
    let title: String
    let message: String

    var body: some View {
        VStack(spacing: 10) {
            Image(systemName: icon)
                .font(.system(size: 28))
                .foregroundStyle(
                    Color(
                        red: 0.957,
                        green: 0.561,
                        blue: 0.694
                    )
                )

            Text(title)
                .font(
                    .system(
                        size: 18,
                        weight: .semibold
                    )
                )
                .foregroundStyle(.white)

            Text(message)
                .font(.system(size: 14))
                .foregroundStyle(
                    .white.opacity(0.6)
                )
                .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity)
        .padding(24)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(
                    Color(
                        red: 0.098,
                        green: 0.059,
                        blue: 0.149
                    )
                    .opacity(0.8)
                )
        )
        .overlay(
            RoundedRectangle(cornerRadius: 16)
                .stroke(
                    Color(
                        red: 0.482,
                        green: 0.122,
                        blue: 0.635
                    )
                    .opacity(0.5),
                    lineWidth: 1
                )
        )
    }
}

#Preview {
    MyPlazaView()
        .environmentObject(GameActivityStore())
}
