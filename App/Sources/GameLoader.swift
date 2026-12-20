import Foundation

class GameLoader {

    static func loadGames() -> [Game] {

        guard let url = Bundle.main.url(
            forResource: "games",
            withExtension: "json"
        ) else {
            print("❌ games.json not found")
            return []
        }

        do {
            let data = try Data(contentsOf: url)

            print("📦 games.json size:", data.count, "bytes")

            let games = try JSONDecoder().decode(
                [Game].self,
                from: data
            )

            print("🎮 Loaded games:", games.count)

            return games

        } catch {
            print("❌ JSON DECODE ERROR:")
            print(error)

            return []
        }
    }
}
