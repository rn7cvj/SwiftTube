import SwiftUI

struct MainPage: View {
    var body: some View {
        NavigationStack {
            ContentUnavailableView(
                "Рекомендации",
                systemImage: "house.fill",
                description: Text("Здесь появятся видео для вас.")
            )
            .navigationTitle("Главная")
        }
    }
}

#Preview {
    MainPage()
}
