//
//  FeedbackView.swift
//  GamePlaza Go
//
//  Created by Hamoody on 9/21/26.
//


import SwiftUI

struct FeedbackView: View {
    @StateObject private var feedbackService = FeedbackService()

    @State private var category = "Bug"
    @State private var message = ""
    @State private var game = ""

    @State private var isSubmitting = false
    @State private var showingSuccess = false
    @State private var errorMessage: String?

    private let categories = [
        "Bug",
        "Game Request",
        "Suggestion",
        "Other"
    ]

    var body: some View {
        Form {
            Section("Feedback") {
                Picker("Category", selection: $category) {
                    ForEach(categories, id: \.self) { category in
                        Text(category)
                    }
                }

                TextField(
                    "Game (optional)",
                    text: $game
                )

                TextEditor(text: $message)
                    .frame(minHeight: 140)
                    .overlay {
                        if message.isEmpty {
                            Text("Tell us what you think...")
                                .foregroundStyle(.secondary)
                                .frame(
                                    maxWidth: .infinity,
                                    maxHeight: .infinity,
                                    alignment: .topLeading
                                )
                                .padding(.top, 8)
                                .padding(.leading, 5)
                                .allowsHitTesting(false)
                        }
                    }
            }

            Section {
                Button {
                    submitFeedback()
                } label: {
                    HStack {
                        Spacer()

                        if isSubmitting {
                            ProgressView()
                        } else {
                            Text("Submit Feedback")
                                .fontWeight(.semibold)
                        }

                        Spacer()
                    }
                }
                .disabled(
                    message.trimmingCharacters(
                        in: .whitespacesAndNewlines
                    ).isEmpty || isSubmitting
                )
            }
        }
        .navigationTitle("Feedback")
        .navigationBarTitleDisplayMode(.large)
        .alert(
            "Feedback Sent",
            isPresented: $showingSuccess
        ) {
            Button("Done") {}
        } message: {
            Text("Thanks for helping improve GamePlaza Go! 🎮")
        }
        .alert(
            "Couldn't Send Feedback",
            isPresented: Binding(
                get: {
                    errorMessage != nil
                },
                set: { value in
                    if !value {
                        errorMessage = nil
                    }
                }
            )
        ) {
            Button("OK") {
                errorMessage = nil
            }
        } message: {
            Text(
                errorMessage
                    ?? "Something went wrong."
            )
        }
    }

    private func submitFeedback() {
        let cleanedMessage = message.trimmingCharacters(
            in: .whitespacesAndNewlines
        )

        let cleanedGame = game.trimmingCharacters(
            in: .whitespacesAndNewlines
        )

        guard !cleanedMessage.isEmpty else {
            return
        }

        isSubmitting = true

        Task {
            do {
                try await feedbackService.submit(
                    category: category.lowercased(),
                    message: cleanedMessage,
                    game: cleanedGame
                )

                message = ""
                game = ""
                isSubmitting = false
                showingSuccess = true

            } catch {
                isSubmitting = false
                errorMessage = error.localizedDescription
            }
        }
    }
}

#Preview {
    NavigationStack {
        FeedbackView()
    }
}