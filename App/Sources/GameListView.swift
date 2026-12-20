import SwiftUI

struct GameListView: View {
    private let games: [Game] = GameLoader.loadGames()
        .sorted {
            $0.label.localizedCaseInsensitiveCompare($1.label)
                == .orderedAscending
        }

    @State private var searchText = ""

    private var filteredGames: [Game] {
        guard !searchText.isEmpty else {
            return games
        }

        return games.filter {
            $0.label.localizedCaseInsensitiveContains(searchText)
        }
    }

    var body: some View {
        ScrollView {
            if filteredGames.isEmpty {
                VStack(spacing: 12) {
                    Image(systemName: "magnifyingglass")
                        .font(.system(size: 36))
                        .foregroundStyle(
                            Color(
                                red: 0.957,
                                green: 0.561,
                                blue: 0.694
                            )
                        )

                    Text("No Games Found")
                        .font(
                            .system(
                                size: 20,
                                weight: .semibold
                            )
                        )
                        .foregroundStyle(.white)

                    Text("Try searching for something else.")
                        .font(.system(size: 15))
                        .foregroundStyle(
                            .white.opacity(0.6)
                        )
                }
                .frame(maxWidth: .infinity)
                .padding(.top, 100)
            } else {
                LazyVStack(spacing: 12) {
                    ForEach(filteredGames) { game in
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
                .padding(16)
            }
        }
        .scrollContentBackground(.hidden)
        .background(.clear)
        .navigationTitle("Games")
        .navigationBarTitleDisplayMode(.large)
        .searchable(
            text: $searchText,
            placement: .navigationBarDrawer(
                displayMode: .always
            ),
            prompt: "Search games"
        )
    }
}

#Preview {
    GameListView()
}

