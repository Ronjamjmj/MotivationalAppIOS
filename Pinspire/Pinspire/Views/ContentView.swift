import SwiftUI

struct ContentView: View {
    @StateObject private var viewModel = PinBoardViewModel()
    @State private var selectedTab = 0

    var body: some View {
        TabView(selection: $selectedTab) {
            BoardView()
                .tabItem { Label("Board",   systemImage: "square.grid.2x2.fill") }
                .tag(0)

            DailyView()
                .tabItem { Label("Daily",   systemImage: "sparkles") }
                .tag(1)

            CoachView()
                .tabItem { Label("Coach",   systemImage: "brain.head.profile") }
                .tag(2)

            FavoritesView()
                .tabItem { Label("Saved",   systemImage: "heart.fill") }
                .tag(3)
        }
        .environmentObject(viewModel)
        .tint(.pastelPink)
        .onAppear {
            let appearance = UITabBarAppearance()
            appearance.configureWithOpaqueBackground()
            appearance.backgroundColor = UIColor(red: 0.99, green: 0.97, blue: 0.96, alpha: 1)
            UITabBar.appearance().standardAppearance   = appearance
            UITabBar.appearance().scrollEdgeAppearance = appearance
        }
    }
}
