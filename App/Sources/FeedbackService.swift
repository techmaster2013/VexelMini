//
//  FeedbackService.swift
//  GamePlaza Go
//
//  Created by Hamoody on 9/21/26.
//


import Foundation
import Combine
import FirebaseCore
import FirebaseFirestore

@MainActor
final class FeedbackService: ObservableObject {

    private var db: Firestore? {
        guard FirebaseApp.app() != nil else { return nil }
        return Firestore.firestore()
    }

    func submit(
        category: String,
        message: String,
        game: String
    ) async throws {

        guard let db else {
            throw FeedbackServiceError.firebaseNotConfigured
        }

        let data: [String: Any] = [
            "category": category,
            "message": message,
            "game": game,
            "source": "GPG",
            "status": "unresolved",
            "createdAt": Timestamp(date: Date())
        ]

        try await db.collection("feedback").addDocument(
            data: data
        )
    }
}


private enum FeedbackServiceError: LocalizedError {
    case firebaseNotConfigured

    var errorDescription: String? {
        "Feedback is unavailable until VexelMini is connected to Firebase."
    }
}
