import SwiftUI

enum MainTab: Hashable {
    case home
    case games
    case myPlaza
    case settings
}

struct MainTabView: View {
    @State private var selectedTab: MainTab = .home

    var body: some View {
        TabView(selection: $selectedTab) {
            NavigationStack {
                HomeView()
            }
            .tabItem {
                Label("Home", systemImage: "house.fill")
            }
            .tag(MainTab.home)

            NavigationStack {
                GameListView()
            }
            .tabItem {
                Label("Games", systemImage: "gamecontroller.fill")
            }
            .tag(MainTab.games)

            NavigationStack {
                MyPlazaView()
            }
            .tabItem {
                Label("MyPlaza", systemImage: "person.fill")
            }
            .tag(MainTab.myPlaza)

            NavigationStack {
                SettingsView()
            }
            .tabItem {
                Label("Settings", systemImage: "gearshape.fill")
            }
            .tag(MainTab.settings)
        }
        .environment(\.mainTabSelection, $selectedTab)
        .toolbarBackground(.hidden, for: .tabBar)
        .scrollContentBackground(.hidden)
        .background(.clear)
        .tint(
            Color(
                red: 0.957,
                green: 0.561,
                blue: 0.694
            )
        )
    }
}

private struct MainTabSelectionKey: EnvironmentKey {
    static let defaultValue: Binding<MainTab>? = nil
}

extension EnvironmentValues {
    var mainTabSelection: Binding<MainTab>? {
        get {
            self[MainTabSelectionKey.self]
        }
        set {
            self[MainTabSelectionKey.self] = newValue
        }
    }
}
