import SwiftUI

struct ContentView: View {
    @StateObject private var downloadManager = GameDownloadManager()
    @StateObject private var activityStore = GameActivityStore()
    @State private var isLoading = true

    var body: some View {
        ZStack {
            // One persistent background for the entire app.
            GamePlazaBackground()
                .ignoresSafeArea()

            if isLoading {
                LoadingView()
                    .transition(.opacity)
            } else {
                MainTabView()
                    .transition(.opacity)
            }
        }
        .environmentObject(downloadManager)
        .environmentObject(activityStore)
        .task {
            try? await Task.sleep(for: .milliseconds(1200))

            withAnimation(.easeInOut(duration: 0.35)) {
                isLoading = false
            }
        }
    }
}

struct LoadingView: View {
    var body: some View {
        VStack(spacing: 18) {
            Text("🎮")
                .font(.system(size: 64))

            Text("GamePlaza Go")
                .font(.system(size: 36, weight: .bold))
                .foregroundStyle(.white)

            HStack(spacing: 10) {
                ProgressView()
                    .tint(.white)

                Text("Loading GamePlaza Go…")
                    .font(.system(size: 16, weight: .medium))
                    .foregroundStyle(.white.opacity(0.75))
            }
        }
    }
}

struct GamePlazaBackground: View {
    @State private var animate = false

    var body: some View {
        ZStack {
            Color(
                red: 0.051,
                green: 0.024,
                blue: 0.098
            )

            LinearGradient(
                colors: [
                    Color(
                        red: 0.102,
                        green: 0.059,
                        blue: 0.180
                    ),
                    Color(
                        red: 0.059,
                        green: 0.031,
                        blue: 0.125
                    ),
                    Color(
                        red: 0.122,
                        green: 0.071,
                        blue: 0.251
                    ),
                    Color(
                        red: 0.051,
                        green: 0.024,
                        blue: 0.098
                    )
                ],
                startPoint: animate ? .leading : .trailing,
                endPoint: animate ? .trailing : .leading
            )

            Circle()
                .fill(
                    Color(
                        red: 0.482,
                        green: 0.122,
                        blue: 0.635
                    )
                    .opacity(0.25)
                )
                .blur(radius: 45)
                .offset(
                    x: animate ? -100 : -200,
                    y: -250
                )

            Circle()
                .fill(
                    Color(
                        red: 0.957,
                        green: 0.561,
                        blue: 0.694
                    )
                    .opacity(0.12)
                )
                .blur(radius: 45)
                .offset(
                    x: animate ? 180 : 100,
                    y: -100
                )
        }
        .animation(
            .linear(duration: 20)
                .repeatForever(autoreverses: true),
            value: animate
        )
        .onAppear {
            animate = true
        }
    }
}

#Preview {
    ContentView()
}
