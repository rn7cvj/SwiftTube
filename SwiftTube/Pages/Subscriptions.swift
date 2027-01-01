//
//  Subscriptions.swift
//  SwiftTube
//
//  Created by Всеволод Пантелеев on 01.01.2027.
//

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
