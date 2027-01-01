import SwiftUI

struct SubscriptionsPage: View {
    var body: some View {
        NavigationStack {
            ContentUnavailableView(
                "Новые видео",
                systemImage: "rectangle.stack.fill",
                description: Text("Здесь появятся видео с каналов, на которые вы подписаны.")
            )
            .navigationTitle("Подписки")
        }
    }
}

#Preview {
    SubscriptionsPage()
}
