//
//  AgeGateView.swift
//  GamePlaza Go
//
//  Created by Hamoody on 9/21/26.
//


import SwiftUI

struct AgeGateView: View {
    let game: Game
    let onContinue: () -> Void

    @State private var showBlockedMessage = false

    var body: some View {
        VStack(spacing: 24) {
            Image(systemName: "18.circle.fill")
                .font(.system(size: 64))
                .foregroundStyle(
                    Color(
                        red: 0.957,
                        green: 0.561,
                        blue: 0.694
                    )
                )

            Text("Age Restricted")
                .font(.system(size: 28, weight: .bold))
                .foregroundStyle(.white)

            Text(
                "My Femboy Roommate is intended for adults only."
            )
            .font(.system(size: 16))
            .foregroundStyle(.white.opacity(0.75))
            .multilineTextAlignment(.center)

            Text(
                "You must be 18 or older to access this game."
            )
            .font(.system(size: 15))
            .foregroundStyle(.white.opacity(0.6))
            .multilineTextAlignment(.center)

            VStack(spacing: 12) {
                Button {
                    showBlockedMessage = true
                } label: {
                    Text("I’m Under 18")
                        .fontWeight(.semibold)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 14)
                }
                .buttonStyle(.bordered)
                .tint(.white.opacity(0.7))

                Button {
                    onContinue()
                } label: {
                    Text("I’m 18 or Older")
                        .fontWeight(.semibold)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 14)
                }
                .buttonStyle(.borderedProminent)
                .tint(
                    Color(
                        red: 0.482,
                        green: 0.122,
                        blue: 0.635
                    )
                )
            }
            .frame(maxWidth: 320)
        }
        .padding(24)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.black)
        .alert(
            "Access Blocked",
            isPresented: $showBlockedMessage
        ) {
            Button("OK") {}
        } message: {
            Text(
                "This game is restricted to users who are 18 or older."
            )
        }
    }
}