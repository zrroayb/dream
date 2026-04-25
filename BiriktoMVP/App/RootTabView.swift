import SwiftUI

struct RootTabView: View {
    var body: some View {
        TabView {
            HomeView()
                .tabItem {
                    Label("Ana Sayfa", systemImage: "house.fill")
                }

            PlaceholderView(title: "Hedefler", icon: "target")
                .tabItem {
                    Label("Hedefler", systemImage: "target")
                }

            PlaceholderView(title: "Profil", icon: "person.crop.circle")
                .tabItem {
                    Label("Profil", systemImage: "person.crop.circle")
                }
        }
    }
}

private struct PlaceholderView: View {
    let title: String
    let icon: String

    var body: some View {
        VStack(spacing: 12) {
            Image(systemName: icon)
                .font(.system(size: 44))
                .foregroundStyle(AppTheme.primary)
            Text(title)
                .font(.title2.bold())
            Text("Bu alan MVP sonrasında genişletilecek.")
                .foregroundStyle(.secondary)
        }
        .padding()
    }
}
