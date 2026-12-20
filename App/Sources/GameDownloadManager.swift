//
//  GameDownloadManager.swift
//  GamePlaza Companion
//
//  Created by Hamoody on 9/21/26.
//

import Foundation
import Combine
import ZIPFoundation

@MainActor
final class GameDownloadManager: ObservableObject {

    @Published private(set) var downloadingIDs: Set<String> = []
    @Published private(set) var downloadedIDs: Set<String> = []

    private let gamesDirectory: URL

    init() {
        let documents = FileManager.default.urls(
            for: .documentDirectory,
            in: .userDomainMask
        )[0]

        gamesDirectory = documents
            .appendingPathComponent("DownloadedGames", isDirectory: true)

        try? FileManager.default.createDirectory(
            at: gamesDirectory,
            withIntermediateDirectories: true
        )

        scanDownloadedGames()
    }

    func isDownloaded(_ game: Game) -> Bool {
        downloadedIDs.contains(game.id)
    }

    func isDownloading(_ game: Game) -> Bool {
        downloadingIDs.contains(game.id)
    }

    func localURL(for game: Game) -> URL? {
        let gameDirectory = gamesDirectory
            .appendingPathComponent(game.id.sha256, isDirectory: true)

        // ZIP games normally use index.html.
        let indexURL = gameDirectory
            .appendingPathComponent("index.html")

        if FileManager.default.fileExists(atPath: indexURL.path) {
            return indexURL
        }

        // Direct HTML games can use their original filename.
        if let htmlFile = try? FileManager.default.contentsOfDirectory(
            at: gameDirectory,
            includingPropertiesForKeys: nil
        ).first(where: {
            $0.pathExtension.lowercased() == "html"
        }) {
            return htmlFile
        }

        return nil
    }

    func download(game: Game) async throws {
        guard let downloadURLString = game.downloadURL,
              let downloadURL = URL(string: downloadURLString) else {
            return
        }

        guard !isDownloading(game) else {
            return
        }

        downloadingIDs.insert(game.id)

        defer {
            downloadingIDs.remove(game.id)
        }

        let (fileURL, _) = try await URLSession.shared.download(
            from: downloadURL
        )

        let gameDirectory = gamesDirectory
            .appendingPathComponent(
                game.id.sha256,
                isDirectory: true
            )

        if FileManager.default.fileExists(
            atPath: gameDirectory.path
        ) {
            try FileManager.default.removeItem(
                at: gameDirectory
            )
        }

        try FileManager.default.createDirectory(
            at: gameDirectory,
            withIntermediateDirectories: true
        )

        let fileExtension = downloadURL
            .pathExtension
            .lowercased()

        switch fileExtension {

        case "zip":
            // Extract ZIP-based games.
            try FileManager.default.unzipItem(
                at: fileURL,
                to: gameDirectory
            )

        case "html", "htm":
            // Save standalone HTML games using their original filename.
            let filename = downloadURL.lastPathComponent.isEmpty
                ? "\(game.id).html"
                : downloadURL.lastPathComponent

            let destinationURL = gameDirectory
                .appendingPathComponent(filename)

            try FileManager.default.copyItem(
                at: fileURL,
                to: destinationURL
            )

        default:
            try? FileManager.default.removeItem(
                at: gameDirectory
            )

            throw DownloadError.unsupportedDownloadType
        }

        guard localURL(for: game) != nil else {
            try? FileManager.default.removeItem(
                at: gameDirectory
            )

            throw DownloadError.missingHTML
        }

        downloadedIDs.insert(game.id)
    }

    func delete(game: Game) throws {
        let gameDirectory = gamesDirectory
            .appendingPathComponent(
                game.id.sha256,
                isDirectory: true
            )

        if FileManager.default.fileExists(
            atPath: gameDirectory.path
        ) {
            try FileManager.default.removeItem(
                at: gameDirectory
            )
        }

        downloadedIDs.remove(game.id)
    }

    private func scanDownloadedGames() {
        guard let contents = try? FileManager.default.contentsOfDirectory(
            at: gamesDirectory,
            includingPropertiesForKeys: nil
        ) else {
            return
        }

        downloadedIDs.removeAll()

        let games = GameLoader.loadGames()

        for directory in contents {
            let hasHTML = localHTMLExists(
                in: directory
            )

            guard hasHTML else {
                continue
            }

            if let game = games.first(where: {
                $0.id.sha256 == directory.lastPathComponent
            }) {
                downloadedIDs.insert(game.id)
            }
        }
    }

    private func localHTMLExists(in directory: URL) -> Bool {
        guard let contents = try? FileManager.default.contentsOfDirectory(
            at: directory,
            includingPropertiesForKeys: nil
        ) else {
            return false
        }

        return contents.contains {
            $0.pathExtension.lowercased() == "html" ||
            $0.pathExtension.lowercased() == "htm"
        }
    }

    enum DownloadError: LocalizedError {
        case missingHTML
        case unsupportedDownloadType

        var errorDescription: String? {
            switch self {
            case .missingHTML:
                return "The downloaded game does not contain an HTML file."

            case .unsupportedDownloadType:
                return "This game uses an unsupported download format."
            }
        }
    }
}

private extension String {

    var sha256: String {
        // Temporary stable filesystem-safe identifier.
        // Uses the game's URL as the source.

        var hash: UInt64 = 14695981039346656037

        for byte in utf8 {
            hash ^= UInt64(byte)
            hash &*= 1099511628211
        }

        return String(
            format: "%016llx",
            hash
        )
    }
}
