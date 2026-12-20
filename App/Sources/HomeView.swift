import SwiftUI

struct HomeView: View {

    @Environment(\.mainTabSelection)
    private var mainTabSelection

    @EnvironmentObject private var activityStore: GameActivityStore

    private let games: [Game] = GameLoader.loadGames()

    private var recentlyPlayedGame: Game? {
        guard let id = activityStore.recentlyPlayedIDs.first else {
            return nil
        }

        return games.first {
            $0.id == id
        }
    }

    private var favoriteGames: [Game] {
        games
            .filter {
                activityStore.favoriteIDs.contains($0.id)
            }
            .sorted {
                $0.label.localizedCaseInsensitiveCompare($1.label)
                    == .orderedAscending
            }
    }

    private var gameOfTheDay: Game? {
        guard !games.isEmpty else {
            return nil
        }

        let calendar = Calendar.current

        let day = calendar.ordinality(
            of: .day,
            in: .year,
            for: Date()
        ) ?? 0

        return games[day % games.count]
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 28) {

                // MARK: Header

                VStack(alignment: .leading, spacing: 12) {

                    Text("🎮 GPG")
                        .font(
                            .system(
                                size: 14,
                                weight: .bold
                            )
                        )
                        .tracking(2)
                        .foregroundStyle(
                            Color(
                                red: 0.957,
                                green: 0.561,
                                blue: 0.694
                            )
                        )

                    Text("Welcome to\nGamePlaza Go!")
                        .font(
                            .system(
                                size: 42,
                                weight: .bold
                            )
                        )
                        .foregroundStyle(.white)

                    Text("website & app by techmaster2013")
                        .font(.system(size: 17))
                        .foregroundStyle(
                            .white.opacity(0.7)
                        )
                }
                .padding(.top, 20)

                // MARK: Browse Games

                Button {
                    mainTabSelection?.wrappedValue = .games
                } label: {
                    HStack {
                        Image(
                            systemName: "gamecontroller.fill"
                        )

                        Text("Browse Games")

                        Spacer()

                        Image(
                            systemName: "arrow.right"
                        )
                    }
                    .font(
                        .system(
                            size: 17,
                            weight: .semibold
                        )
                    )
                    .foregroundStyle(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 15)
                    .padding(.horizontal, 18)
                    .background(
                        LinearGradient(
                            colors: [
                                Color(
                                    red: 0.482,
                                    green: 0.122,
                                    blue: 0.635
                                ),
                                Color(
                                    red: 0.404,
                                    green: 0.227,
                                    blue: 0.718
                                )
                            ],
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                    )
                    .clipShape(
                        RoundedRectangle(
                            cornerRadius: 14
                        )
                    )
                }

                // MARK: Continue Playing

                if let game = recentlyPlayedGame {

                    VStack(
                        alignment: .leading,
                        spacing: 14
                    ) {

                        Text("CONTINUE PLAYING")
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

                        NavigationLink {
                            GameDetailView(game: game)
                        } label: {

                            HStack(spacing: 14) {

                                Image(
                                    systemName:
                                        "gamecontroller.fill"
                                )
                                .font(.system(size: 24))
                                .foregroundStyle(
                                    Color(
                                        red: 0.957,
                                        green: 0.561,
                                        blue: 0.694
                                    )
                                )

                                VStack(
                                    alignment: .leading,
                                    spacing: 4
                                ) {

                                    Text(game.label)
                                        .font(
                                            .system(
                                                size: 18,
                                                weight: .semibold
                                            )
                                        )
                                        .foregroundStyle(.white)

                                    Text("Continue playing")
                                        .font(.system(size: 14))
                                        .foregroundStyle(
                                            .white.opacity(0.6)
                                        )
                                }

                                Spacer()

                                Image(
                                    systemName: "play.fill"
                                )
                                .foregroundStyle(.white)
                            }
                            .padding(18)
                            .frame(maxWidth: .infinity)
                            .background(
                                RoundedRectangle(
                                    cornerRadius: 16
                                )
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
                                RoundedRectangle(
                                    cornerRadius: 16
                                )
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

                // MARK: Quick Access

                VStack(
                    alignment: .leading,
                    spacing: 14
                ) {

                    Text("QUICK ACCESS")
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

                    Button {
                        mainTabSelection?.wrappedValue = .myPlaza
                    } label: {
                        QuickCard(
                            icon: "star.fill",
                            title: "Favorites"
                        )
                    }
                    .buttonStyle(.plain)

                    Button {
                        mainTabSelection?.wrappedValue = .myPlaza
                    } label: {
                        QuickCard(
                            icon: "clock.fill",
                            title: "Recently Played"
                        )
                    }
                    .buttonStyle(.plain)

                    Button {
                        mainTabSelection?.wrappedValue = .games
                    } label: {
                        QuickCard(
                            icon: "square.grid.2x2.fill",
                            title: "All Games"
                        )
                    }
                    .buttonStyle(.plain)

                    NavigationLink {
                        FeedbackView()
                    } label: {
                        QuickCard(
                            icon: "bubble.left.and.bubble.right.fill",
                            title: "Feedback"
                        )
                    }
                    .buttonStyle(.plain)
                }

                // MARK: Favorites

                if !favoriteGames.isEmpty {

                    VStack(
                        alignment: .leading,
                        spacing: 14
                    ) {

                        Text("YOUR FAVORITES")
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

                        ForEach(
                            favoriteGames.prefix(3)
                        ) { game in

                            NavigationLink {
                                GameDetailView(game: game)
                            } label: {
                                GameRow(game: game)
                            }
                            .buttonStyle(.plain)
                        }
                    }
                }

                // MARK: Game of the Day

                if let game = gameOfTheDay {

                    VStack(
                        alignment: .leading,
                        spacing: 14
                    ) {

                        Text("THE GAME OF THE DAY")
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

                        NavigationLink {
                            GameDetailView(game: game)
                        } label: {

                            VStack(
                                alignment: .leading,
                                spacing: 10
                            ) {

                                Text("🎮")
                                    .font(.system(size: 42))

                                Text(game.label)
                                    .font(
                                        .system(
                                            size: 24,
                                            weight: .bold
                                        )
                                    )
                                    .foregroundStyle(.white)

                                Text("Today's featured game. Changes Daily!")
                                    .foregroundStyle(
                                        .white.opacity(0.65)
                                    )

                                HStack {

                                    Text("Play Now")

                                    Image(
                                        systemName: "play.fill"
                                    )
                                }
                                .font(
                                    .system(
                                        size: 15,
                                        weight: .semibold
                                    )
                                )
                                .foregroundStyle(.white)
                                .padding(
                                    .horizontal,
                                    16
                                )
                                .padding(
                                    .vertical,
                                    10
                                )
                                .background(
                                    Color(
                                        red: 0.482,
                                        green: 0.122,
                                        blue: 0.635
                                    )
                                )
                                .clipShape(
                                    RoundedRectangle(
                                        cornerRadius: 10
                                    )
                                )
                            }
                            .padding(20)
                            .frame(
                                maxWidth: .infinity,
                                alignment: .leading
                            )
                            .background(
                                RoundedRectangle(
                                    cornerRadius: 22
                                )
                                .fill(
                                    LinearGradient(
                                        colors: [
                                            Color(
                                                red: 0.145,
                                                green: 0.086,
                                                blue: 0.227
                                            ),
                                            Color(
                                                red: 0.075,
                                                green: 0.043,
                                                blue: 0.114
                                            )
                                        ],
                                        startPoint: .topLeading,
                                        endPoint: .bottomTrailing
                                    )
                                )
                            )
                            .overlay(
                                RoundedRectangle(
                                    cornerRadius: 22
                                )
                                .stroke(
                                    Color(
                                        red: 0.957,
                                        green: 0.561,
                                        blue: 0.694
                                    )
                                    .opacity(0.35),
                                    lineWidth: 1
                                )
                            )
                        }
                        .buttonStyle(.plain)
                    }
                }
            }
            .padding(.horizontal, 20)
            .padding(.bottom, 30)
        }
        .scrollContentBackground(.hidden)
        .background(.clear)
    }
}

// MARK: - Quick Card

struct QuickCard: View {

    let icon: String
    let title: String

    var body: some View {

        HStack(spacing: 12) {

            Image(systemName: icon)
                .font(.system(size: 20))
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
                        size: 16,
                        weight: .semibold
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
        .padding(16)
        .frame(maxWidth: .infinity)
        .background(
            RoundedRectangle(cornerRadius: 16)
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
            RoundedRectangle(cornerRadius: 16)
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
}

#Preview {
    HomeView()
        .environmentObject(GameActivityStore())
}
