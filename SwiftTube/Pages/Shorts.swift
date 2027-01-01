import SwiftUI

struct ShortsPage: View {
    var body: some View {
        NavigationStack {
            ContentUnavailableView(
                "Короткие видео",
                systemImage: "play.square.fill",
                description: Text("Здесь появится лента Shorts.")
            )
            .navigationTitle("Shorts")
        }
    }
}

#Preview {
    ShortsPage()
}
